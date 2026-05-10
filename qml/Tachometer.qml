import QtQuick
import OpenDash

Item {
    id: root
    width: 250
    height: 250

    // Support an overriding value for the sweep animation
    property double displayValue: VehicleData.rpm
    property double maxValue: 8000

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
            ctx.lineWidth = 8;
            ctx.arc(centerX, centerY, radius, 0.75 * Math.PI, 2.25 * Math.PI);
            ctx.stroke();

            // Progress Arc
            var activeColor = displayValue > 6000 ? "#ff0000" : Style.accentColor;
            var endAngle = 0.75 * Math.PI + (displayValue / maxValue) * (1.5 * Math.PI);
            
            // Fast Glow (Outer transparent arc)
            ctx.beginPath();
            ctx.strokeStyle = activeColor;
            ctx.globalAlpha = 0.3;
            ctx.lineWidth = 16;
            ctx.arc(centerX, centerY, radius, 0.75 * Math.PI, endAngle);
            ctx.stroke();

            // Core Solid Arc
            ctx.beginPath();
            ctx.globalAlpha = 1.0;
            ctx.strokeStyle = activeColor;
            ctx.lineWidth = 8;
            ctx.arc(centerX, centerY, radius, 0.75 * Math.PI, endAngle);
            ctx.stroke();

            var needleX = centerX + Math.cos(endAngle) * (radius - 5);
            var needleY = centerY + Math.sin(endAngle) * (radius - 5);

            // Fast Glow (Needle)
            ctx.beginPath();
            ctx.moveTo(centerX, centerY);
            ctx.lineTo(needleX, needleY);
            ctx.strokeStyle = activeColor;
            ctx.globalAlpha = 0.3;
            ctx.lineWidth = 10;
            ctx.stroke();

            // Core Solid Needle
            ctx.beginPath();
            ctx.moveTo(centerX, centerY);
            ctx.lineTo(needleX, needleY);
            ctx.globalAlpha = 1.0;
            ctx.lineWidth = 4;
            ctx.stroke();
        }

        Connections {
            target: Style
            function onModeChanged() { canvas.requestPaint() }
        }
    }

    Column {
        anchors.centerIn: parent
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: (root.displayValue / 1000).toFixed(1)
            color: Style.textColor
            font.pixelSize: 48
            font.bold: true
        }
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: "RPM x1000"
            color: Style.dimTextColor
            font.pixelSize: 14
        }
    }
}
