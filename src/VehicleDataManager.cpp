#include "VehicleDataManager.h"
#include <QDebug>
#include <cmath>

VehicleDataManager::VehicleDataManager(QObject *parent)
    : QObject(parent)
{
    m_timer = new QTimer(this);
    connect(m_timer, &QTimer::timeout, this, &VehicleDataManager::updateSimulation);
    m_timer->start(16);
}

double VehicleDataManager::speed() const
{
    return std::abs(m_velocity);
}

void VehicleDataManager::setGasPedal(bool pressed)
{
    m_gasPedal = pressed;
}

void VehicleDataManager::setBrakePedal(bool pressed)
{
    m_brakePedal = pressed;
}

void VehicleDataManager::toggleTurnSignalLeft()
{
    m_turnSignalLeft = !m_turnSignalLeft;
    if (m_turnSignalLeft) m_turnSignalRight = false;
    emit turnSignalLeftChanged();
    emit turnSignalRightChanged();
}

void VehicleDataManager::toggleTurnSignalRight()
{
    m_turnSignalRight = !m_turnSignalRight;
    if (m_turnSignalRight) m_turnSignalLeft = false;
    emit turnSignalLeftChanged();
    emit turnSignalRightChanged();
}

void VehicleDataManager::toggleParkingBrake()
{
    m_parkingBrake = !m_parkingBrake;
    emit parkingBrakeChanged();
}

void VehicleDataManager::toggleHeadlights()
{
    m_headlights = !m_headlights;
    if (!m_headlights) m_highBeams = false;
    emit headlightsChanged();
    emit highBeamsChanged();
}

void VehicleDataManager::toggleHighBeams()
{
    if (m_headlights) {
        m_highBeams = !m_highBeams;
        emit highBeamsChanged();
    }
}

void VehicleDataManager::toggleManualMode()
{
    if (m_selector == Manual) {
        m_selector = Drive;
    } else {
        m_selector = Manual;
        if (m_currentGear <= 0 && std::abs(m_velocity) < 1.0) {
            m_currentGear = 1;
        }
    }
    updateGearDisplay();
}

void VehicleDataManager::shiftUp()
{
    if (m_selector == Manual) {
        if (m_currentGear < 6) m_currentGear++;
    } else {
        if (m_selector == Park) m_selector = Reverse;
        else if (m_selector == Reverse) m_selector = Neutral;
        else if (m_selector == Neutral) m_selector = Drive;
    }
    updateGearDisplay();
}

void VehicleDataManager::shiftDown()
{
    if (m_selector == Manual) {
        if (m_currentGear > -1) m_currentGear--;
    } else {
        if (std::abs(m_velocity) < 1.0) {
            if (m_selector == Drive) m_selector = Neutral;
            else if (m_selector == Neutral) m_selector = Reverse;
            else if (m_selector == Reverse) m_selector = Park;
        } else if (m_selector == Drive) {
            m_selector = Neutral;
        }
    }
    updateGearDisplay();
}

void VehicleDataManager::updateGearDisplay()
{
    switch (m_selector) {
        case Park: m_gearStr = "P"; break;
        case Reverse: m_gearStr = "R"; break;
        case Neutral: m_gearStr = "N"; break;
        case Drive: m_gearStr = QString("D%1").arg(m_currentGear > 0 ? m_currentGear : 1); break;
        case Manual:
            if (m_currentGear == 0) m_gearStr = "N";
            else if (m_currentGear == -1) m_gearStr = "R";
            else m_gearStr = QString("M%1").arg(m_currentGear);
            break;
    }
    emit gearChanged();
}

double VehicleDataManager::getGearRatio(int gear)
{
    switch (gear) {
        case -1: return 80.0; // Reverse is torque-heavy
        case 0: return 0.0;
        case 1: return 120.0;
        case 2: return 70.0;
        case 3: return 50.0;
        case 4: return 35.0;
        case 5: return 28.0;
        case 6: return 22.0;
        default: return 120.0;
    }
}

void VehicleDataManager::updateSimulation()
{
    double dt = 0.016;
    double acceleration = 0.0;

    if (m_selector != Manual) {
        if (m_selector == Park || m_selector == Neutral) {
            m_currentGear = 0;
        } else if (m_selector == Reverse) {
            m_currentGear = -1;
        } else if (m_selector == Drive) {
            double absSpeed = std::abs(m_velocity);
            int oldGear = m_currentGear;
            if (absSpeed > 180) m_currentGear = 6;
            else if (absSpeed > 130) m_currentGear = 5;
            else if (absSpeed > 90) m_currentGear = 4;
            else if (absSpeed > 60) m_currentGear = 3;
            else if (absSpeed > 30) m_currentGear = 2;
            else m_currentGear = 1;
            
            if (oldGear != m_currentGear) updateGearDisplay();
        }
    }

    if (m_gasPedal && m_currentGear != 0) {
        if (m_rpm >= m_maxRpm) {
            acceleration = 0.0;
            // Pop the check engine light if user abuses the rev limiter
            if (!m_checkEngine) {
                m_checkEngine = true;
                emit checkEngineChanged();
            }
        } else {
            double torque = 15.0 - (std::abs(m_currentGear) * 1.5);
            if (m_currentGear < 0) acceleration = -torque;
            else acceleration = torque;
        }
    }

    double drag = 1.0 + (m_velocity * m_velocity * 0.0001);
    if (m_velocity > 0.1) acceleration -= drag;
    else if (m_velocity < -0.1) acceleration += drag;

    if (m_brakePedal) {
        if (m_velocity > 0) acceleration -= 30.0;
        else if (m_velocity < 0) acceleration += 30.0;
    }

    if (m_parkingBrake) {
        if (m_velocity > 0) acceleration -= 40.0;
        else if (m_velocity < 0) acceleration += 40.0;
    }

    if (m_currentGear != 0 && !m_gasPedal && m_rpm > 2000) {
        double eb = 2.0;
        if (m_currentGear > 0) acceleration -= eb;
        else acceleration += eb;
    }

    m_velocity += acceleration * dt;

    if (std::abs(m_velocity) < 0.5 && !m_gasPedal && (m_brakePedal || m_parkingBrake || m_selector == Park)) {
        m_velocity = 0.0;
        acceleration = 0.0;
    }

    if (m_velocity > 220) m_velocity = 220;
    if (m_velocity < -60) m_velocity = -60;

    if (m_currentGear != 0) {
        double targetRpm = m_idleRpm + (std::abs(m_velocity) * getGearRatio(m_currentGear));
        m_rpm += (targetRpm - m_rpm) * 0.2;
        if (std::abs(m_velocity) < 5 && m_gasPedal) m_rpm += 500 * dt;
    } else {
        if (m_gasPedal) m_rpm += 5000 * dt;
        else m_rpm -= 3000 * dt;
    }
    
    if (m_rpm < m_idleRpm) m_rpm = m_idleRpm;
    if (m_rpm > m_maxRpm) m_rpm = m_maxRpm;

    double fuelBurnRate = 0.0001; 
    if (m_gasPedal) fuelBurnRate += (m_rpm / m_maxRpm) * 0.005;
    m_fuelLevel -= fuelBurnRate * dt;
    if (m_fuelLevel < 0) m_fuelLevel = 0;

    double targetTemp = 90.0;
    if (m_rpm > 5000) targetTemp = 100.0 + ((m_rpm - 5000) / 3000.0) * 15.0;
    
    if (m_coolantTemp < targetTemp) m_coolantTemp += (m_rpm / 1000.0) * 0.02 * dt;
    else if (m_coolantTemp > targetTemp) m_coolantTemp -= 0.1 * dt;

    // Odometer
    double distanceKm = (std::abs(m_velocity) / 3600.0) * dt;
    if (distanceKm > 0) {
        m_odometer += distanceKm;
        emit odometerChanged();
    }

    emit speedChanged();
    emit rpmChanged();
    emit fuelLevelChanged();
    emit coolantTempChanged();
}
