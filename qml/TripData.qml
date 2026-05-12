import QtQuick
import QtQuick.Layouts
import OpenDash

Row {
    id: root
    spacing: 36
    
    property var stats: [
        { label: "trip", value: "248.6", unit: "km" },
        { label: "avg", value: "62", unit: "km/h" },
        { label: "since", value: "3:42", unit: "h" }
    ]

    Repeater {
        model: root.stats
        delegate: Column {
            spacing: 4
            
            Text {
                anchors.horizontalCenter: parent.horizontalCenter
                text: modelData.value
                color: Style.fg
                font.family: Style.fontDisplay
                font.pixelSize: 28
                font.weight: Font.DemiBold
                lineHeight: 1
                
                Text {
                    anchors.left: parent.right
                    anchors.bottom: parent.bottom
                    anchors.leftMargin: 3
                    text: modelData.unit
                    color: Style.fg2
                    font.family: Style.fontDisplay
                    font.pixelSize: 14
                }
            }
            
            Text {
                anchors.horizontalCenter: parent.horizontalCenter
                text: modelData.label.toUpperCase()
                color: Style.fg2
                font.family: Style.fontUI
                font.pixelSize: 10
                font.weight: Font.DemiBold
                font.letterSpacing: 10 * 0.16
            }
        }
    }
}
