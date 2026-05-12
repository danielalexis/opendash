#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <QWindow>
#include <QCommandLineParser>
#include "VehicleDataManager.h"
#include "CanBusManager.h"
#include "EcuManager.h"

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);
    app.setApplicationName("OpenDash");
    app.setApplicationVersion("0.1-beta");

    QCommandLineParser parser;
    parser.setApplicationDescription("OpenDash Vehicle Dashboard");
    parser.addHelpOption();
    parser.addVersionOption();
    
    QCommandLineOption ecuOption(QStringList() << "e" << "ecu", 
            "Path to ECU JSON database", "path", 
            "ecu/15-40_V35_CAN_V_MESSAGE_LIST_OFFICIAL_04_03_2016_20160315T100200.json");
    parser.addOption(ecuOption);
    
    QCommandLineOption interfaceOption(QStringList() << "i" << "interface",
            "CAN interface name", "name", "can0");
    parser.addOption(interfaceOption);

    QCommandLineOption pluginOption(QStringList() << "p" << "plugin",
            "Qt SerialBus plugin", "plugin", "socketcan");
    parser.addOption(pluginOption);

    parser.process(app);

    VehicleDataManager vehicleData;
    CanBusManager canManager;
    EcuManager ecuManager;

    // Connect ECU manager to Vehicle data
    QObject::connect(&ecuManager, &EcuManager::parameterUpdated, &vehicleData, &VehicleDataManager::updateParameter);
    
    // Connect CAN manager to ECU manager
    QObject::connect(&canManager, &CanBusManager::frameReceived, &ecuManager, &EcuManager::processFrame);

    // Load ECU database
    QString ecuPath = parser.value(ecuOption);
    if (ecuManager.loadEcuJson(ecuPath)) {
        qDebug() << "Successfully loaded ECU database:" << ecuPath;
    } else {
        qWarning() << "Failed to load ECU database from" << ecuPath << ". Simulation mode will be active.";
    }

    // Try to connect to CAN bus
    QString plugin = parser.value(pluginOption);
    QString interface = parser.value(interfaceOption);

#ifndef Q_OS_LINUX
    // Override defaults for non-linux systems if not specified
    if (!parser.isSet(pluginOption)) plugin = "virtualcan";
#endif

    if (canManager.connectDevice(plugin, interface)) {
        vehicleData.setSimulationEnabled(false);
        vehicleData.setCanActive(true);
        qDebug() << "Connected to" << plugin << ":" << interface << ". Simulation disabled.";
    } else {
        vehicleData.setCanActive(false);
        qDebug() << "Could not connect to CAN device. Simulation remains active.";
    }

    QQmlApplicationEngine engine;
    engine.rootContext()->setContextProperty("VehicleData", &vehicleData);

    const QUrl url(u"qrc:/OpenDash/qml/Main.qml"_qs);
    QObject::connect(&engine, &QQmlApplicationEngine::objectCreated,
                     &app, [url](QObject *obj, const QUrl &objUrl) {
        if (!obj && url == objUrl)
            QCoreApplication::exit(-1);
    }, Qt::QueuedConnection);
    engine.load(url);

    // Automotive refinements for the target device
#ifdef Q_OS_LINUX
    if (!engine.rootObjects().isEmpty()) {
        QWindow *window = qobject_cast<QWindow *>(engine.rootObjects().first());
        if (window) {
            window->showFullScreen();
            window->setCursor(Qt::BlankCursor); // Hide cursor for touchscreen
        }
    }
#endif

    return app.exec();
}
