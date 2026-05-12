#ifndef CANBUSMANAGER_H
#define CANBUSMANAGER_H

#include <QObject>
#include <QCanBus>
#include <QCanBusDevice>
#include <QCanBusFrame>
#include <QTimer>

class CanBusManager : public QObject
{
    Q_OBJECT
public:
    explicit CanBusManager(QObject *parent = nullptr);
    ~CanBusManager();

    bool connectDevice(const QString &plugin, const QString &interface);
    void disconnectDevice();

signals:
    void frameReceived(const QCanBusFrame &frame);
    void errorOccurred(const QString &error);

private slots:
    void readFrames();
    void handleError(QCanBusDevice::CanBusError error);

private:
    QCanBusDevice *m_canDevice = nullptr;
};

#endif // CANBUSMANAGER_H
