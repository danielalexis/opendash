import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import OpenDash

Item {
    id: root
    width: 1280
    height: 480

    property string currentTheme: "Classic"

    Rectangle {
        anchors.fill: parent
        color: Style.backgroundColor

        // The Dashboard Layout (Static Snapshot)
        Item {
            anchors.fill: parent
            anchors.margins: 20

            // Top Bar
            RowLayout {
                anchors.top: parent.top
                anchors.horizontalCenter: parent.horizontalCenter
                spacing: 50
                TurnIndicator { active: false; isLeft: true }
                Row {
                    spacing: 10
                    Telltale { icon: "Ⓟ"; active: true; activeColor: "red" }
                    Telltale { icon: "⚙"; active: false; activeColor: "orange" }
                    Telltale { icon: "🌡"; active: false; activeColor: "red" }
                    Telltale { icon: "⛽"; active: false; activeColor: "orange" }
                }
                TurnIndicator { active: false; isLeft: false }
            }

            // Main Gauges (Static Values)
            RowLayout {
                anchors.centerIn: parent
                spacing: 100
                Tachometer {
                    Layout.alignment: Qt.AlignVCenter
                    displayValue: 2500 // Static RPM
                }
                Speedometer {
                    Layout.alignment: Qt.AlignVCenter
                    displayValue: 85 // Static Speed
                }
            }

            // Bottom Bar
            RowLayout {
                anchors.bottom: parent.bottom
                anchors.left: parent.left
                anchors.right: parent.right
                
                Column {
                    Text { text: "FUEL"; color: Style.dimTextColor; font.pixelSize: 12 }
                    Rectangle {
                        width: 200; height: 10; color: "#333"
                        Rectangle { width: 150; height: parent.height; color: Style.accentColor }
                    }
                }
                Item { Layout.fillWidth: true }
                Text { text: "D"; color: Style.accentColor; font.pixelSize: 48; font.bold: true }
                Item { Layout.fillWidth: true }
                Column {
                    Layout.alignment: Qt.AlignRight
                    Text { text: "TEMP"; color: Style.dimTextColor; font.pixelSize: 12; anchors.right: parent.right }
                    Rectangle {
                        width: 200; height: 10; color: "#333"
                        Rectangle { width: 120; height: parent.height; color: Style.accentColor; anchors.right: parent.right }
                    }
                }
            }
        }

        // Theme Toggle Overlay (for viewer only)
        Row {
            anchors.top: parent.top
            anchors.left: parent.left
            anchors.margins: 10
            spacing: 10
            Repeater {
                model: ["Classic", "Sport", "Eco"]
                Button {
                    text: modelData
                    onClicked: {
                        if (text === "Classic") Style.mode = Style.themeClassic
                        if (text === "Sport") Style.mode = Style.themeSport
                        if (text === "Eco") Style.mode = Style.themeEco
                    }
                }
            }
        }
    }
}
