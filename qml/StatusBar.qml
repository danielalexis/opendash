import QtQuick
import QtQuick.Layouts
import OpenDash

Rectangle {
    id: root
    width: 1280
    height: 50
    color: "transparent"
    
    border.width: 0
    
    Rectangle {
        anchors.bottom: parent.bottom
        width: parent.width
        height: 1
        color: Style.line
    }

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: 28
        anchors.rightMargin: 28
        spacing: 16

        Row {
            spacing: 16
            Pill { text: VehicleData.manualMode ? "MANUAL" : "SPORT"; type: "amber"; active: true }
            Pill { text: "LANE KEEP"; type: "neutral"; active: false }
            Pill { text: "CRUISE 75"; type: "cyan"; active: true }
        }

        Item { Layout.fillWidth: true }

        Text {
            id: timeLabel
            text: Qt.formatTime(new Date(), "HH:mm")
            color: Style.fg1
            font.family: Style.fontMono
            font.pixelSize: 16
            font.letterSpacing: 16 * 0.06
        }

        Item { Layout.fillWidth: true }

        Row {
            spacing: 12
            Pill { text: "LTE"; type: "neutral"; active: true }
            Pill { text: "GPS · 9 SAT"; type: "cyan"; active: true }
            Pill { text: "23 °C"; type: "neutral"; active: true }
        }
    }
    
    Timer {
        interval: 60000
        running: true
        repeat: true
        onTriggered: timeLabel.text = Qt.formatTime(new Date(), "HH:mm")
    }
}
