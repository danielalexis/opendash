import QtQuick
import OpenDash

Item {
    id: root
    width: 40
    height: 40

    property string icon: ""
    property bool active: false
    property color activeColor: "red"

    Rectangle {
        anchors.fill: parent
        color: "transparent"
        border.color: active ? activeColor : "#333333"
        border.width: 1
        radius: 4

        Text {
            anchors.centerIn: parent
            text: root.icon
            color: root.active ? root.activeColor : "#333333"
            font.pixelSize: 20
        }
    }
}
