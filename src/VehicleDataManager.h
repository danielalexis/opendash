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

private slots:
    void updateSimulation();

private:
    double m_velocity = 0.0;
    double m_rpm = 800.0;
    double m_fuelLevel = 100.0;
    double m_coolantTemp = 20.0;
    double m_odometer = 12530.0; // Start with some fake mileage
    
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

    QTimer *m_timer;
    bool m_gasPedal = false;
    bool m_brakePedal = false;
    
    const double m_idleRpm = 800.0;
    const double m_maxRpm = 8000.0;
    double getGearRatio(int gear);
    void updateGearDisplay();
};

#endif // VEHICLEDATAMANAGER_H
