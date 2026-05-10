import QtQuick
import OpenDash

Item {
    id: root
    width: 300
    height: 300

    property double displayValue: VehicleData.speed
    property double maxValue: 220

    onDisplayValueChanged: canvas.requestPaint()

    Canvas {
        id: canvas
        anchors.fill: parent
        onPaint: {
            var ctx = getContext("2d");
            ctx.clearRect(0, 0, width, height);

            var centerX = width / 2;
            var centerY = height / 2;
            var radius = Math.min(width, height) / 2 - 10;

            // Background Arc
            ctx.beginPath();
            ctx.strokeStyle = "#333333";
            ctx.lineWidth = 15;
            ctx.arc(centerX, centerY, radius, 0.75 * Math.PI, 2.25 * Math.PI);
            ctx.stroke();

            // Progress Arc
            var endAngle = 0.75 * Math.PI + (displayValue / maxValue) * (1.5 * Math.PI);
            
            // Fast Glow (Outer transparent arc)
            ctx.beginPath();
            ctx.strokeStyle = Style.accentColor;
            ctx.globalAlpha = 0.3;
            ctx.lineWidth = 25;
            ctx.arc(centerX, centerY, radius, 0.75 * Math.PI, endAngle);
            ctx.stroke();

            // Core Solid Arc
            ctx.beginPath();
            ctx.globalAlpha = 1.0;
            ctx.strokeStyle = Style.accentColor;
            ctx.lineWidth = 15;
            ctx.arc(centerX, centerY, radius, 0.75 * Math.PI, endAngle);
            ctx.stroke();

            var needleX = centerX + Math.cos(endAngle) * (radius - 5);
            var needleY = centerY + Math.sin(endAngle) * (radius - 5);

            // Fast Glow (Needle)
            ctx.beginPath();
            ctx.moveTo(centerX, centerY);
            ctx.lineTo(needleX, needleY);
            ctx.strokeStyle = Style.accentColor;
            ctx.globalAlpha = 0.3;
            ctx.lineWidth = 12;
            ctx.stroke();

            // Core Solid Needle
            ctx.beginPath();
            ctx.moveTo(centerX, centerY);
            ctx.lineTo(needleX, needleY);
            ctx.globalAlpha = 1.0;
            ctx.lineWidth = 6;
            ctx.stroke();
        }
        
        // Redraw when theme changes
        Connections {
            target: Style
            function onModeChanged() { canvas.requestPaint() }
        }
    }

    Column {
        anchors.centerIn: parent
        spacing: -10
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: Math.round(root.displayValue)
            color: Style.textColor
            font.pixelSize: 64
            font.bold: true
        }
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: "km/h"
            color: Style.dimTextColor
            font.pixelSize: 18
        }
    }
}
