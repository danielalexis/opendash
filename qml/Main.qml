import QtQuick
import QtQuick.Window
import QtQuick.Controls
import QtQuick.Layouts
import OpenDash

Window {
    id: window
    width: 1280
    height: 480
    visible: true
    title: qsTr("OpenDash - Instrument Cluster")
    color: Style.backgroundColor

    property bool viewerMode: false
    property bool isStartingUp: true
    property double sweepValue: 0.0

    // Check headlights from VehicleData to toggle night mode
    Connections {
        target: VehicleData
        function onHeadlightsChanged() {
            Style.nightMode = VehicleData.headlights
        }
    }

    SequentialAnimation on sweepValue {
        id: startupAnim
        running: true
        NumberAnimation { to: 1.0; duration: 800; easing.type: Easing.OutCubic }
        NumberAnimation { to: 0.0; duration: 800; easing.type: Easing.InOutQuad }
        onFinished: window.isStartingUp = false
    }

    // Mock Viewer Layer (Static)
    MockViewer {
        anchors.fill: parent
        visible: window.viewerMode
        z: 100
    }

    // Dashboard Layout (Active Simulation)
    Item {
        anchors.fill: parent
        anchors.margins: 20
        visible: !window.viewerMode

        // --- Top Bar (Turn Signals & Telltales) ---
        RowLayout {
            anchors.top: parent.top
            anchors.horizontalCenter: parent.horizontalCenter
            spacing: 50

            TurnIndicator {
                active: VehicleData.turnSignalLeft
                isLeft: true
            }

            Row {
                spacing: 10
                Telltale { icon: "◖"; active: VehicleData.headlights; activeColor: "green" }
                Telltale { icon: "𖠄"; active: VehicleData.highBeams; activeColor: "blue" }
                Telltale { icon: "Ⓟ"; active: VehicleData.parkingBrake; activeColor: "red" }
                Telltale { icon: "⚙"; active: VehicleData.checkEngine; activeColor: "orange" }
                Telltale { icon: "🌡"; active: VehicleData.coolantTemp > 110; activeColor: "red" }
                Telltale { icon: "⛽"; active: VehicleData.fuelLevel < 15; activeColor: "orange" }
            }

            TurnIndicator {
                active: VehicleData.turnSignalRight
                isLeft: false
            }
        }

        // --- Main Gauges ---
        RowLayout {
            anchors.centerIn: parent
            spacing: 100

            Tachometer {
                Layout.alignment: Qt.AlignVCenter
                displayValue: window.isStartingUp ? (window.sweepValue * maxValue) : VehicleData.rpm
            }

            Speedometer {
                Layout.alignment: Qt.AlignVCenter
                displayValue: window.isStartingUp ? (window.sweepValue * maxValue) : VehicleData.speed
            }
        }

        // --- Bottom Bar (Gear & Status) ---
        RowLayout {
            anchors.bottom: parent.bottom
            anchors.left: parent.left
            anchors.right: parent.right
            
            Column {
                Text { text: "FUEL"; color: Style.dimTextColor; font.pixelSize: 12 }
                Rectangle {
                    width: 200; height: 10; color: "#333"
                    Rectangle {
                        width: parent.width * (VehicleData.fuelLevel / 100)
                        height: parent.height; color: Style.accentColor
                    }
                }
            }

            Item { Layout.fillWidth: true }

            Column {
                Layout.alignment: Qt.AlignHCenter
                spacing: 5
                Text {
                    text: VehicleData.gear
                    color: Style.accentColor
                    font.pixelSize: 48
                    font.bold: true
                    anchors.horizontalCenter: parent.horizontalCenter
                }
                Text {
                    text: VehicleData.odometer.toFixed(1) + " km"
                    color: Style.dimTextColor
                    font.pixelSize: 16
                    anchors.horizontalCenter: parent.horizontalCenter
                }
            }

            Item { Layout.fillWidth: true }

            Column {
                Layout.alignment: Qt.AlignRight
                Text { text: "TEMP"; color: Style.dimTextColor; font.pixelSize: 12; anchors.right: parent.right }
                Rectangle {
                    width: 200; height: 10; color: "#333"
                    Rectangle {
                        width: parent.width * (VehicleData.coolantTemp / 120)
                        height: parent.height; color: Style.accentColor
                        anchors.right: parent.right
                    }
                }
            }
        }
    }

    // Input handling for simulation
    Item {
        focus: true
        Keys.onPressed: (event) => {
            if (event.isAutoRepeat) return; // Prevent spamming
            if (window.isStartingUp) return; // Ignore input during startup sweep
            
            if (event.key === Qt.Key_W) VehicleData.setGasPedal(true)
            if (event.key === Qt.Key_S) VehicleData.setBrakePedal(true)
            if (event.key === Qt.Key_A) VehicleData.toggleTurnSignalLeft()
            if (event.key === Qt.Key_D) VehicleData.toggleTurnSignalRight()
            if (event.key === Qt.Key_P || event.key === Qt.Key_Space) VehicleData.toggleParkingBrake()
            
            // Lights
            if (event.key === Qt.Key_L) VehicleData.toggleHeadlights()
            if (event.key === Qt.Key_H) VehicleData.toggleHighBeams()
            if (event.key === Qt.Key_I) startupAnim.restart() // Trigger sweep

            // Manual Gearbox Controls
            if (event.key === Qt.Key_M) VehicleData.toggleManualMode()
            if (event.key === Qt.Key_E) VehicleData.shiftUp()
            if (event.key === Qt.Key_Q) VehicleData.shiftDown()

            // Theme switching
            if (event.key === Qt.Key_1) Style.mode = Style.themeClassic
            if (event.key === Qt.Key_2) Style.mode = Style.themeSport
            if (event.key === Qt.Key_3) Style.mode = Style.themeEco

            // Toggle Viewer Mode
            if (event.key === Qt.Key_V) viewerMode = !viewerMode
        }
        Keys.onReleased: (event) => {
            if (event.isAutoRepeat) return; // Prevent spamming
            if (event.key === Qt.Key_W) VehicleData.setGasPedal(false)
            if (event.key === Qt.Key_S) VehicleData.setBrakePedal(false)
        }
    }
}
