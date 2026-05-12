#include "EcuManager.h"
#include <QFile>
#include <QDebug>
#include <QJsonDocument>
#include <QJsonArray>
#include <QJsonObject>
#include <QtMath>

EcuManager::EcuManager(QObject *parent) : QObject(parent)
{
}

bool EcuManager::loadEcuJson(const QString &filePath)
{
    QFile file(filePath);
    if (!file.open(QIODevice::ReadOnly)) {
        qWarning() << "Could not open ECU file:" << filePath;
        return false;
    }

    QByteArray rawData = file.readAll();
    QJsonDocument doc = QJsonDocument::fromJson(rawData);
    if (doc.isNull()) {
        qWarning() << "Failed to parse ECU JSON:" << filePath;
        return false;
    }

    QJsonObject root = doc.object();
    QJsonObject dataItems = root["data"].toObject();
    QJsonArray requests = root["requests"].toArray();
    bool globalBigEndian = root["endian"].toString("Big") == "Big";

    m_messages.clear();

    for (int i = 0; i < requests.size(); ++i) {
        QJsonObject req = requests[i].toObject();
        QString sentIdStr = req["sentbytes"].toString();
        if (sentIdStr.isEmpty()) continue;

        bool ok;
        uint32_t id = sentIdStr.toUInt(&ok, 16);
        if (!ok) continue;

        MessageDef msgDef;
        msgDef.id = id;
        msgDef.name = req["name"].toString();

        QJsonObject receiveItems = req["receivebyte_dataitems"].toObject();
        for (auto it = receiveItems.begin(); it != receiveItems.end(); ++it) {
            QString paramName = it.key();
            QJsonObject itemRef = it.value().toObject();

            if (dataItems.contains(paramName)) {
                QJsonObject dDef = dataItems[paramName].toObject();
                ParameterDef p;
                p.name = paramName;
                p.startByte = itemRef["firstbyte"].toInt() - 1; // DDT4ALL is 1-based
                p.startBit = itemRef["bitoffset"].toInt(0);
                p.bitLength = dDef["bitscount"].toInt(8);
                p.scale = dDef["step"].toDouble(1.0);
                p.offset = dDef["offset"].toDouble(0.0);
                p.unit = dDef["unit"].toString();
                p.isBigEndian = globalBigEndian;

                msgDef.parameters.append(p);
            }
        }

        if (!msgDef.parameters.isEmpty()) {
            m_messages[id] = msgDef;
        }
    }

    qDebug() << "Loaded" << m_messages.count() << "message definitions from" << filePath;
    return true;
}

void EcuManager::processFrame(const QCanBusFrame &frame)
{
    uint32_t id = frame.frameId();
    if (!m_messages.contains(id)) return;

    const MessageDef &msg = m_messages[id];
    QByteArray data = frame.payload();

    for (const ParameterDef &p : msg.parameters) {
        double value = extractValue(data, p);
        emit parameterUpdated(p.name, value);
    }
}

double EcuManager::extractValue(const QByteArray &data, const ParameterDef &p)
{
    if (p.startByte < 0 || p.startByte >= data.size()) return 0.0;

    uint64_t raw = 0;
    int bitsToRead = p.bitLength;
    int currentByte = p.startByte;
    int currentBit = p.startBit;

    // DDT4ALL bit mapping can be tricky, especially with Big Endian.
    // This is a simplified version that handles basic multi-byte fields.
    if (p.isBigEndian) {
        // Simple Big Endian multi-byte (Motorola)
        for (int i = 0; i < (bitsToRead + 7) / 8; ++i) {
            if (currentByte + i < data.size()) {
                raw = (raw << 8) | static_cast<uint8_t>(data[currentByte + i]);
            }
        }
        // Shift right to align
        // Note: DDT4ALL bitoffset in Big Endian is sometimes from the LSB of the last byte or MSB of first.
        // For now, assume bitoffset is from the end of the field in the last byte.
        raw >>= currentBit;
    } else {
        // Little Endian (Intel)
        for (int i = 0; i < (bitsToRead + 7) / 8; ++i) {
            if (currentByte + i < data.size()) {
                raw |= (static_cast<uint8_t>(data[currentByte + i]) << (i * 8));
            }
        }
        raw >>= currentBit;
    }

    uint64_t mask = (1ULL << p.bitLength) - 1;
    raw &= mask;

    return (static_cast<double>(raw) * p.scale) + p.offset;
}
