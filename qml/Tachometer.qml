import QtQuick
import OpenDash

Gauge {
    id: root
    width: 320
    height: 320

    property double displayValue: VehicleData.rpm
    
    value: displayValue
    minValue: 0
    maxValue: 8000
    color: Style.amber
    label: "rpm"
    unit: "x1000"
    bigText: (displayValue / 1000).toFixed(1)
    smallText: "kw " + Math.round(VehicleData.rpm / 80) // Mock power
    redlineFrom: 6500
    ticks: 9
}
