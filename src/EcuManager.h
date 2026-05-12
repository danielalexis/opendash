#ifndef ECUMANAGER_H
#define ECUMANAGER_H

#include <QObject>
#include <QMap>
#include <QJsonObject>
#include <QCanBusFrame>

struct ParameterDef {
    QString name;
    int startByte; // 0-based
    int startBit;  // 0-7
    int bitLength;
    double scale;
    double offset;
    bool isBigEndian;
    QString unit;
};

struct MessageDef {
    uint32_t id;
    QString name;
    QList<ParameterDef> parameters;
};

class EcuManager : public QObject
{
    Q_OBJECT
public:
    explicit EcuManager(QObject *parent = nullptr);

    bool loadEcuJson(const QString &filePath);
    void processFrame(const QCanBusFrame &frame);

signals:
    void parameterUpdated(const QString &name, double value);

private:
    QMap<uint32_t, MessageDef> m_messages;
    double extractValue(const QByteArray &data, const ParameterDef &def);
};

#endif // ECUMANAGER_H
