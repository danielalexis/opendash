import QtQuick
import QtQuick.Layouts
import OpenDash

Rectangle {
    id: root
    width: 1280
    height: 68
    color: Style.bgInset
    
    border.width: 0
    Rectangle {
        anchors.top: parent.top
        width: parent.width
        height: 1
        color: Style.line
    }

    Row {
        anchors.centerIn: parent
        spacing: 8

        Lamp { icon: "⇦"; colorType: "amber"; on: VehicleData.turnSignalLeft }
        Lamp { icon: "◖"; colorType: "green"; on: VehicleData.headlights }
        Lamp { icon: "𖠄"; colorType: "cyan"; on: VehicleData.highBeams }
        Lamp { icon: "ABS"; colorType: "yellow"; on: false }
        Lamp { icon: "!"; colorType: "red"; on: VehicleData.parkingBrake }
        Lamp { icon: "⑇"; colorType: "red"; on: false } // Seatbelt
        Lamp { icon: "⛽"; colorType: "yellow"; on: VehicleData.fuelLevel < 15 }
        Lamp { icon: "⚡"; colorType: "green"; on: true } // Charging / OK
        Lamp { icon: "(!)"; colorType: "yellow"; on: false } // TPMS
        Lamp { icon: "⚙"; colorType: "yellow"; on: VehicleData.checkEngine }
        Lamp { icon: "🚪"; colorType: "red"; on: false } // Door
        Lamp { icon: "⇨"; colorType: "amber"; on: VehicleData.turnSignalRight }
    }
}
