import QtQuick
import QtQuick.Window
import QtQuick.Controls
import QtQuick.Layouts
import OpenDash

Window {
    id: window
    width: 1280
    height: 560
    visible: true
    title: qsTr("OpenDash - Instrument Cluster")
    color: Style.bg

    property bool viewerMode: false
    property bool isStartingUp: true
    property double sweepValue: 0.0

    // Background Gradient and Glow
    Rectangle {
        anchors.fill: parent
        gradient: Gradient {
            GradientStop { position: 0.0; color: "#07090C" }
            GradientStop { position: 1.0; color: "#04060A" }
        }
    }
    
    Rectangle {
        anchors.fill: parent
        opacity: 0.05
        gradient: Gradient {
            GradientStop { position: 0.0; color: "transparent" }
            GradientStop { position: 1.0; color: Style.cyan }
        }
        z: 1
    }

    SequentialAnimation on sweepValue {
        id: startupAnim
        running: true
        NumberAnimation { to: 1.0; duration: 800; easing.type: Easing.OutCubic }
        NumberAnimation { to: 0.0; duration: 800; easing.type: Easing.InOutQuad }
        onFinished: window.isStartingUp = false
    }

    // Dashboard Layout
    Item {
        anchors.fill: parent
        visible: !window.viewerMode

        StatusBar {
            id: statusbar
            anchors.top: parent.top
            z: 2
        }

        RowLayout {
            anchors.top: statusbar.bottom
            anchors.bottom: warnings.top
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.margins: 28
            spacing: 20

            // Left: Tach
            Item {
                Layout.fillWidth: true
                Layout.fillHeight: true
                Tachometer {
                    anchors.centerIn: parent
                    displayValue: window.isStartingUp ? (window.sweepValue * maxValue) : VehicleData.rpm
                }
            }

            // Center
            Column {
                Layout.alignment: Qt.AlignVCenter
                spacing: 8
                
                TripData {
                    anchors.horizontalCenter: parent.horizontalCenter
                }
                
                CenterReadout {
                    anchors.horizontalCenter: parent.horizontalCenter
                    speed: window.isStartingUp ? (window.sweepValue * 220) : VehicleData.speed
                }
            }

            // Right: Battery
            Item {
                Layout.fillWidth: true
                Layout.fillHeight: true
                BatteryGauge {
                    anchors.centerIn: parent
                    displayValue: VehicleData.fuelLevel
                }
            }
        }

        NavCallout {
            anchors.bottom: warnings.top
            anchors.bottomMargin: 20
            anchors.horizontalCenter: parent.horizontalCenter
            z: 3
        }

        WarningRow {
            id: warnings
            anchors.bottom: parent.bottom
            z: 2
        }
    }

    // Mock Viewer Layer (Static)
    MockViewer {
        anchors.fill: parent
        visible: window.viewerMode
        z: 100
    }

    // Input handling for simulation
    Item {
        focus: true
        Keys.onPressed: (event) => {
            if (event.isAutoRepeat) return; 
            if (window.isStartingUp) return; 
            
            if (event.key === Qt.Key_W) VehicleData.setGasPedal(true)
            if (event.key === Qt.Key_S) VehicleData.setBrakePedal(true)
            if (event.key === Qt.Key_A) VehicleData.toggleTurnSignalLeft()
            if (event.key === Qt.Key_D) VehicleData.toggleTurnSignalRight()
            if (event.key === Qt.Key_P || event.key === Qt.Key_Space) VehicleData.toggleParkingBrake()
            
            if (event.key === Qt.Key_L) VehicleData.toggleHeadlights()
            if (event.key === Qt.Key_H) VehicleData.toggleHighBeams()
            if (event.key === Qt.Key_I) startupAnim.restart() 

            if (event.key === Qt.Key_M) VehicleData.toggleManualMode()
            if (event.key === Qt.Key_E) VehicleData.shiftUp()
            if (event.key === Qt.Key_Q) VehicleData.shiftDown()

            if (event.key === Qt.Key_1) Style.mode = Style.themeClassic
            if (event.key === Qt.Key_2) Style.mode = Style.themeSport
            if (event.key === Qt.Key_3) Style.mode = Style.themeEco

            if (event.key === Qt.Key_V) viewerMode = !viewerMode
        }
        Keys.onReleased: (event) => {
            if (event.isAutoRepeat) return; 
            if (event.key === Qt.Key_W) VehicleData.setGasPedal(false)
            if (event.key === Qt.Key_S) VehicleData.setBrakePedal(false)
        }
    }
}
