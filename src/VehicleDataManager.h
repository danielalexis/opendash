#ifndef VEHICLEDATAMANAGER_H
#define VEHICLEDATAMANAGER_H

#include <QObject>
#include <QTimer>

class VehicleDataManager : public QObject
{
    Q_OBJECT
    Q_PROPERTY(double speed READ speed NOTIFY speedChanged)
    Q_PROPERTY(double rpm READ rpm NOTIFY rpmChanged)
    Q_PROPERTY(double fuelLevel READ fuelLevel NOTIFY fuelLevelChanged)
    Q_PROPERTY(double coolantTemp READ coolantTemp NOTIFY coolantTempChanged)
    Q_PROPERTY(QString gear READ gear NOTIFY gearChanged)
    Q_PROPERTY(bool turnSignalLeft READ turnSignalLeft NOTIFY turnSignalLeftChanged)
    Q_PROPERTY(bool turnSignalRight READ turnSignalRight NOTIFY turnSignalRightChanged)
    Q_PROPERTY(bool parkingBrake READ parkingBrake NOTIFY parkingBrakeChanged)
    Q_PROPERTY(bool checkEngine READ checkEngine NOTIFY checkEngineChanged)
    Q_PROPERTY(double odometer READ odometer NOTIFY odometerChanged)
    Q_PROPERTY(bool headlights READ headlights NOTIFY headlightsChanged)
    Q_PROPERTY(bool highBeams READ highBeams NOTIFY highBeamsChanged)
    Q_PROPERTY(bool canActive READ canActive NOTIFY canActiveChanged)
    
    // New Telltales
    Q_PROPERTY(bool seatbeltDriver READ seatbeltDriver NOTIFY seatbeltDriverChanged)
    Q_PROPERTY(bool seatbeltPassenger READ seatbeltPassenger NOTIFY seatbeltPassengerChanged)
    Q_PROPERTY(bool absWarning READ absWarning NOTIFY absWarningChanged)
    Q_PROPERTY(bool oilWarning READ oilWarning NOTIFY oilWarningChanged)
    Q_PROPERTY(bool batteryWarning READ batteryWarning NOTIFY batteryWarningChanged)
    Q_PROPERTY(bool airbagWarning READ airbagWarning NOTIFY airbagWarningChanged)
    Q_PROPERTY(bool doorOpenWarning READ doorOpenWarning NOTIFY doorOpenWarningChanged)

public:
    explicit VehicleDataManager(QObject *parent = nullptr);

    double speed() const;
    double rpm() const { return m_rpm; }
    double fuelLevel() const { return m_fuelLevel; }
    double coolantTemp() const { return m_coolantTemp; }
    QString gear() const { return m_gearStr; }
    bool turnSignalLeft() const { return m_turnSignalLeft; }
    bool turnSignalRight() const { return m_turnSignalRight; }
    bool parkingBrake() const { return m_parkingBrake; }
    bool checkEngine() const { return m_checkEngine; }
    double odometer() const { return m_odometer; }
    bool headlights() const { return m_headlights; }
    bool highBeams() const { return m_highBeams; }
    bool canActive() const { return m_canActive; }
    
    bool seatbeltDriver() const { return m_seatbeltDriver; }
    bool seatbeltPassenger() const { return m_seatbeltPassenger; }
    bool absWarning() const { return m_absWarning; }
    bool oilWarning() const { return m_oilWarning; }
    bool batteryWarning() const { return m_batteryWarning; }
    bool airbagWarning() const { return m_airbagWarning; }
    bool doorOpenWarning() const { return m_doorOpenWarning; }

public slots:
    void setGasPedal(bool pressed);
    void setBrakePedal(bool pressed);
    void toggleTurnSignalLeft();
    void toggleTurnSignalRight();
    void toggleManualMode();
    void toggleParkingBrake();
    void toggleHeadlights();
    void toggleHighBeams();
    void shiftUp();
    void shiftDown();

    void updateParameter(const QString &name, double value);
    void setSimulationEnabled(bool enabled) { m_simulationEnabled = enabled; }
    void setCanActive(bool active);

signals:
    void speedChanged();
    void rpmChanged();
    void fuelLevelChanged();
    void coolantTempChanged();
    void gearChanged();
    void turnSignalLeftChanged();
    void turnSignalRightChanged();
    void parkingBrakeChanged();
    void checkEngineChanged();
    void odometerChanged();
    void headlightsChanged();
    void highBeamsChanged();
    void canActiveChanged();
    
    void seatbeltDriverChanged();
    void seatbeltPassengerChanged();
    void absWarningChanged();
    void oilWarningChanged();
    void batteryWarningChanged();
    void airbagWarningChanged();
    void doorOpenWarningChanged();

private slots:
    void updateSimulation();

private:
    double m_velocity = 0.0;
    double m_rpm = 800.0;
    double m_fuelLevel = 100.0;
    double m_coolantTemp = 20.0;
    double m_odometer = 12530.0;
    
    enum Selector { Park, Reverse, Neutral, Drive, Manual };
    Selector m_selector = Park;
    int m_currentGear = 0;
    QString m_gearStr = "P";
    
    bool m_turnSignalLeft = false;
    bool m_turnSignalRight = false;
    bool m_parkingBrake = true;
    bool m_checkEngine = false;
    bool m_headlights = false;
    bool m_highBeams = false;
    bool m_canActive = false;
    
    bool m_seatbeltDriver = false;
    bool m_seatbeltPassenger = false;
    bool m_absWarning = false;
    bool m_oilWarning = false;
    bool m_batteryWarning = false;
    bool m_airbagWarning = false;
    bool m_doorOpenWarning = false;

    QTimer *m_timer;
    bool m_gasPedal = false;
    bool m_brakePedal = false;
    bool m_simulationEnabled = true;
    
    const double m_idleRpm = 800.0;
    const double m_maxRpm = 8000.0;
    double getGearRatio(int gear);
    void updateGearDisplay();
};

#endif // VEHICLEDATAMANAGER_H
