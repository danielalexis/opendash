#include "CanBusManager.h"
#include <QDebug>

CanBusManager::CanBusManager(QObject *parent) : QObject(parent)
{
}

CanBusManager::~CanBusManager()
{
    disconnectDevice();
}

bool CanBusManager::connectDevice(const QString &plugin, const QString &interface)
{
    if (m_canDevice) {
        disconnectDevice();
    }

    QString errorString;
    m_canDevice = QCanBus::instance()->createDevice(plugin, interface, &errorString);

    if (!m_canDevice) {
        emit errorOccurred(tr("Error creating CAN device: %1").arg(errorString));
        return false;
    }

    connect(m_canDevice, &QCanBusDevice::framesReceived, this, &CanBusManager::readFrames);
    connect(m_canDevice, &QCanBusDevice::errorOccurred, this, &CanBusManager::handleError);

    if (!m_canDevice->connectDevice()) {
        emit errorOccurred(tr("Error connecting to CAN device: %1").arg(m_canDevice->errorString()));
        delete m_canDevice;
        m_canDevice = nullptr;
        return false;
    }

    qDebug() << "CAN Device connected:" << interface << "using plugin" << plugin;
    return true;
}

void CanBusManager::disconnectDevice()
{
    if (m_canDevice) {
        m_canDevice->disconnectDevice();
        delete m_canDevice;
        m_canDevice = nullptr;
    }
}

void CanBusManager::readFrames()
{
    if (!m_canDevice)
        return;

    while (m_canDevice->framesAvailable()) {
        const QCanBusFrame frame = m_canDevice->readFrame();
        emit frameReceived(frame);
    }
}

void CanBusManager::handleError(QCanBusDevice::CanBusError error)
{
    if (m_canDevice)
        emit errorOccurred(m_canDevice->errorString());
}
