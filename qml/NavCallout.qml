import QtQuick
import QtQuick.Layouts
import OpenDash

Rectangle {
    id: root
    width: 480
    height: 84
    radius: 12
    color: Style.bg2
    border.width: 1
    border.color: Style.line

    property string distance: "0.4 km"
    property string instruction: "TURN RIGHT"
    property string street: "FOLSOM ST"
    property string eta: "14:47"

    RowLayout {
        anchors.fill: parent
        anchors.margins: 14
        spacing: 16

        // Turn arrow placeholder
        Rectangle {
            width: 56
            height: 56
            radius: 8
            color: Qt.rgba(0.35, 0.9, 1, 0.12)
            border.width: 1
            border.color: Qt.rgba(0.35, 0.9, 1, 0.4)
            
            Text {
                anchors.centerIn: parent
                text: "➜"
                color: Style.cyan
                font.pixelSize: 32
            }
        }

        ColumnLayout {
            spacing: 2
            Text {
                text: root.distance
                color: Style.fg
                font.family: Style.fontDisplay
                font.pixelSize: 28
                font.weight: Font.DemiBold
                
                Text {
                    anchors.left: parent.right
                    anchors.bottom: parent.bottom
                    anchors.leftMargin: 8
                    anchors.bottomMargin: 4
                    text: "· " + root.instruction
                    color: Style.fg2
                    font.family: Style.fontDisplay
                    font.pixelSize: 18
                }
            }
            Text {
                text: "onto "
                color: Style.fg1
                font.family: Style.fontUI
                font.pixelSize: 13
                
                Text {
                    anchors.left: parent.right
                    text: root.street
                    color: Style.fg
                    font.family: Style.fontUI
                    font.pixelSize: 13
                    font.weight: Font.Bold
                }
            }
        }

        Item { Layout.fillWidth: true }

        Column {
            Layout.alignment: Qt.AlignRight
            Text {
                anchors.right: parent.right
                text: root.eta
                color: Style.fg
                font.family: Style.fontMono
                font.pixelSize: 18
            }
            Text {
                anchors.right: parent.right
                text: "ARRIVE"
                color: Style.fg2
                font.family: Style.fontUI
                font.pixelSize: 10
                font.letterSpacing: 1.4 // 0.14em
            }
        }
    }
}
