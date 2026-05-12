import QtQuick
import OpenDash

Gauge {
    id: root
    width: 320
    height: 320

    property double displayValue: VehicleData.fuelLevel
    
    value: displayValue
    minValue: 0
    maxValue: 100
    color: Style.ok
    label: "battery"
    unit: "287 mi"
    bigText: Math.round(displayValue) + "%"
    smallText: "charging 142 kW"
    ticks: 11
}
