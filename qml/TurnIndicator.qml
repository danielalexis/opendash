import QtQuick
import OpenDash

Item {
    id: root
    width: 50
    height: 50

    property bool active: false
    property bool isLeft: true

    Timer {
        id: blinkTimer
        interval: 500
        running: root.active
        repeat: true
        onTriggered: arrow.visible = !arrow.visible
        onRunningChanged: if (!running) arrow.visible = false
    }

    Text {
        id: arrow
        anchors.centerIn: parent
        text: root.isLeft ? "◀" : "▶"
        color: "#00ff00"
        font.pixelSize: 40
        visible: false
    }
}
