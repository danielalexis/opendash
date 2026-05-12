import QtQuick
import QtQuick.Layouts
import OpenDash

Rectangle {
    id: root
    property string text: ""
    property string type: "neutral" // amber, cyan, neutral
    property bool active: false

    radius: height / 2
    height: 24
    width: label.width + (active && type !== "neutral" ? 22 : 20)
    
    color: type === "amber" ? Style.amberLo : (type === "cyan" ? Style.cyanLo : Style.bg2)
    opacity: active ? 1.0 : 0.5
    
    border.width: 1
    border.color: type === "amber" ? Style.amber : (type === "cyan" ? Style.cyan : Style.lineStrong)

    Row {
        anchors.centerIn: parent
        spacing: 6

        Rectangle {
            visible: root.active && root.type !== "neutral"
            width: 7
            height: 7
            radius: 3.5
            color: root.type === "amber" ? Style.amber : Style.cyan
        }

        Text {
            id: label
            text: root.text.toUpperCase()
            color: root.type === "amber" ? Style.amber : (root.type === "cyan" ? Style.cyan : Style.fg1)
            font.family: Style.fontUI
            font.pixelSize: 11
            font.weight: Font.Bold
            font.letterSpacing: 1.32 // 0.12em * 11px
        }
    }
}
