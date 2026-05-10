pragma Singleton
import QtQuick

QtObject {
    readonly property int themeClassic: 0
    readonly property int themeSport: 1
    readonly property int themeEco: 2

    property int mode: themeClassic
    
    // Controlled by Main.qml based on VehicleData
    property bool nightMode: false

    // Colors (Dim if nightMode is true)
    property color backgroundColor: mode === themeSport ? (nightMode ? "#0d0000" : "#1a0000") : 
                                    (mode === themeEco ? (nightMode ? "#000d00" : "#001a00") : 
                                                         (nightMode ? "#050505" : "#000000"))
    
    property color accentColor: mode === themeSport ? "#ff0000" : (mode === themeEco ? "#00ff00" : "#00ccff")
    
    property color textColor: nightMode ? "#aaaaaa" : "#ffffff"
    property color dimTextColor: nightMode ? "#444444" : "#888888"

    // Fonts
    property string fontFamily: "Orbitron"

    // Animation speeds
    property int fastAnimation: 150
    property int mediumAnimation: 300
    property int slowAnimation: 600
}
