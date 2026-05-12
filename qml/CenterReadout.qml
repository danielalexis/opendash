import QtQuick
import QtQuick.Layouts
import OpenDash

Column {
    id: root
    spacing: 6
    
    property string gear: VehicleData.gear
    property double speed: VehicleData.speed
    property string unit: "KM/H"
    property int limit: 65

    // Gear strip
    Row {
        anchors.horizontalCenter: parent.horizontalCenter
        spacing: 14
        
        Repeater {
            model: ["P", "R", "N", "D", "S"]
            delegate: Text {
                text: modelData
                color: modelData === root.gear ? Style.amber : Style.fg3
                font.family: Style.fontDisplay
                font.pixelSize: 22
                font.weight: Font.DemiBold
                font.letterSpacing: 22 * 0.1
            }
        }
    }

    // Speed
    Text {
        anchors.horizontalCenter: parent.horizontalCenter
        text: Math.round(root.speed)
        color: Style.fg
        font.family: Style.fontDisplay
        font.pixelSize: 156
        font.weight: Font.DemiBold
        lineHeight: 1
        font.letterSpacing: -0.04 * font.pixelSize
    }

    Text {
        anchors.horizontalCenter: parent.horizontalCenter
        text: root.unit
        color: Style.cyan
        font.family: Style.fontUI
        font.pixelSize: 14
        font.weight: Font.DemiBold
        font.letterSpacing: 14 * 0.2
    }

    // Speed Limit
    Row {
        visible: root.limit > 0
        anchors.horizontalCenter: parent.horizontalCenter
        topPadding: 8
        spacing: 10
        
        Rectangle {
            width: 44
            height: 24
            radius: 4
            color: Qt.rgba(1, 1, 1, 0.04)
            border.width: 1
            border.color: Qt.rgba(1, 1, 1, 0.1)
            
            Row {
                anchors.centerIn: parent
                spacing: 6
                
                Rectangle {
                    width: 22
                    height: 22
                    radius: 11
                    color: "#F5F8FA"
                    border.width: 2
                    border.color: "#FF4D4D"
                    
                    Text {
                        anchors.centerIn: parent
                        text: root.limit
                        color: "#07090C"
                        font.family: Style.fontDisplay
                        font.pixelSize: 12
                        font.weight: Font.Bold
                    }
                }
                
                Text {
                    text: "LIMIT"
                    color: Style.fg2
                    font.family: Style.fontUI
                    font.pixelSize: 9
                    font.weight: Font.DemiBold
                    font.letterSpacing: 9 * 0.14
                }
            }
        }
    }
}
