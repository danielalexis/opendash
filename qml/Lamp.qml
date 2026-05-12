import QtQuick
import OpenDash

Rectangle {
    id: root
    property string colorType: "neutral" // amber, red, yellow, green, cyan, neutral
    property bool on: false
    property string icon: "" // Using string for now, could be SVG path
    
    width: 44
    height: 44
    radius: 6
    
    color: on ? getBaseColor() + "22" : "transparent"
    border.width: 1
    border.color: on ? getBaseColor() + "55" : Qt.rgba(1, 1, 1, 0.06)
    
    function getBaseColor() {
        switch(colorType) {
            case "amber": return "#FFB020";
            case "red": return "#FF4D4D";
            case "yellow": return "#FFD23F";
            case "green": return "#3DD68C";
            case "cyan": return "#5BE7FF";
            default: return "#5B6573";
        }
    }

    Text {
        anchors.centerIn: parent
        text: root.icon
        font.pixelSize: 22
        color: root.on ? root.getBaseColor() : Style.fg3
    }
    
    Behavior on color { ColorAnimation { duration: Style.fastAnimation } }
    Behavior on border.color { ColorAnimation { duration: Style.fastAnimation } }
}
