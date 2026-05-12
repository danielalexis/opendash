pragma Singleton
import QtQuick

QtObject {
    // Colors from OpenDash Design System
    readonly property color bg: "#07090C"
    readonly property color bg1: "#0D1116"
    readonly property color bg2: "#141A21"
    readonly property color bg3: "#1C242D"
    readonly property color bg4: "#283340"
    readonly property color bgInset: "#04060A"

    readonly property color line: Qt.rgba(1, 1, 1, 0.06)
    readonly property color lineStrong: Qt.rgba(1, 1, 1, 0.12)
    readonly property color lineFocus: Qt.rgba(0.35, 0.9, 1, 0.55)

    readonly property color fg: "#F5F8FA"
    readonly property color fg1: "#C7D0DA"
    readonly property color fg2: "#8A95A2"
    readonly property color fg3: "#5B6573"
    readonly property color fgInv: "#07090C"

    readonly property color amber: "#FFB020"
    readonly property color amberHi: "#FFC34D"
    readonly property color amberLo: "#C9871A"
    readonly property color amberGlow: Qt.rgba(1, 0.69, 0.125, 0.35)

    readonly property color cyan: "#5BE7FF"
    readonly property color cyanHi: "#9CF2FF"
    readonly property color cyanLo: "#2BB4CC"
    readonly property color cyanGlow: Qt.rgba(0.35, 0.9, 1, 0.3)

    readonly property color ok: "#3DD68C"
    readonly property color okBg: Qt.rgba(0.24, 0.84, 0.55, 0.12)
    readonly property color warn: "#FFD23F"
    readonly property color warnBg: Qt.rgba(1, 0.82, 0.25, 0.12)
    readonly property color danger: "#FF4D4D"
    readonly property color dangerBg: Qt.rgba(1, 0.3, 0.3, 0.14)

    // Telemetry colors
    readonly property color chSpeed: "#5BE7FF"
    readonly property color chRpm: "#FFB020"
    readonly property color chFuel: "#3DD68C"
    readonly property color chBattery: "#B89BFF"
    readonly property color chCoolant: "#FF8A5B"
    readonly property color chOil: "#FFD23F"

    // Legacy properties (kept for compatibility during transition, mapped to new system)
    property bool nightMode: false
    property int themeClassic: 0
    property int themeSport: 1
    property int themeEco: 2
    property int mode: themeClassic

    property color backgroundColor: bg
    property color accentColor: mode === themeSport ? amber : (mode === themeEco ? ok : cyan)
    property color textColor: fg
    property color dimTextColor: fg2

    // Fonts
    property string fontDisplay: "Saira Condensed"
    property string fontUI: "Sora"
    property string fontMono: "JetBrains Mono"
    
    // Fallbacks if fonts aren't installed
    property string fontFamily: fontUI

    // Animation speeds
    readonly property int fastAnimation: 120
    readonly property int mediumAnimation: 220
    readonly property int slowAnimation: 400
}
