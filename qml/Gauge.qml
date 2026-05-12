import QtQuick
import OpenDash

Item {
    id: root
    width: 320
    height: 320

    property double value: 0
    property double minValue: 0
    property double maxValue: 100
    property double thickness: 10
    property color color: Style.cyan
    property string label: ""
    property string unit: ""
    property string bigText: ""
    property string smallText: ""
    property double redlineFrom: -1
    property int ticks: 9

    onValueChanged: canvas.requestPaint()
    onMinValueChanged: canvas.requestPaint()
    onMaxValueChanged: canvas.requestPaint()
    onColorChanged: canvas.requestPaint()

    Canvas {
        id: canvas
        anchors.fill: parent
        antialiasing: true

        onPaint: {
            var ctx = getContext("2d");
            ctx.reset();
            ctx.clearRect(0, 0, width, height);

            var cx = width / 2;
            var cy = height / 2;
            var r = (Math.min(width, height) - root.thickness * 2) / 2 - 8;

            var startAng = 0.75 * Math.PI; // 135 deg
            var endAng = 2.25 * Math.PI;   // 405 deg (360 + 45)
            var totalAng = endAng - startAng;
            var valAng = startAng + ((root.value - root.minValue) / (root.maxValue - root.minValue)) * totalAng;

            // Background Circle with Gradient
            var grad = ctx.createRadialGradient(cx, cy, 0, cx, cy, r + 20);
            grad.addColorStop(0, "#0D1116");
            grad.addColorStop(1, "#04060A");
            ctx.fillStyle = grad;
            ctx.beginPath();
            ctx.arc(cx, cy, r + 20, 0, 2 * Math.PI);
            ctx.fill();
            
            ctx.strokeStyle = Qt.rgba(1, 1, 1, 0.06);
            ctx.lineWidth = 1;
            ctx.stroke();

            // Track
            ctx.beginPath();
            ctx.strokeStyle = Qt.rgba(1, 1, 1, 0.06);
            ctx.lineWidth = root.thickness;
            ctx.lineCap = "round";
            ctx.arc(cx, cy, r, startAng, endAng);
            ctx.stroke();

            // Redline
            if (root.redlineFrom !== -1) {
                var redlineStart = startAng + ((root.redlineFrom - root.minValue) / (root.maxValue - root.minValue)) * totalAng;
                ctx.beginPath();
                ctx.strokeStyle = Style.danger;
                ctx.globalAlpha = 0.7;
                ctx.lineWidth = root.thickness;
                ctx.arc(cx, cy, r, redlineStart, endAng);
                ctx.stroke();
                ctx.globalAlpha = 1.0;
            }

            // Progress with Glow
            ctx.beginPath();
            ctx.strokeStyle = root.color;
            ctx.lineWidth = root.thickness;
            ctx.lineCap = "round";
            ctx.shadowBlur = 8;
            ctx.shadowColor = root.color;
            ctx.arc(cx, cy, r, startAng, valAng);
            ctx.stroke();
            ctx.shadowBlur = 0;

            // Ticks
            ctx.strokeStyle = Style.fg2;
            ctx.lineWidth = 1.5;
            for (var i = 0; i < root.ticks; i++) {
                var a = startAng + (i / (root.ticks - 1)) * totalAng;
                var x1 = cx + (r + 6) * Math.cos(a);
                var y1 = cy + (r + 6) * Math.sin(a);
                var x2 = cx + (r + 14) * Math.cos(a);
                var y2 = cy + (r + 14) * Math.sin(a);
                ctx.beginPath();
                ctx.moveTo(x1, y1);
                ctx.lineTo(x2, y2);
                ctx.stroke();
            }
        }
    }

    Column {
        anchors.centerIn: parent
        spacing: 4

        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: root.bigText
            color: Style.fg
            font.family: Style.fontDisplay
            font.pixelSize: root.width * 0.28
            font.weight: Font.DemiBold
            font.letterSpacing: -0.02 * font.pixelSize
        }

        Text {
            visible: root.smallText !== ""
            anchors.horizontalCenter: parent.horizontalCenter
            text: root.smallText
            color: Style.fg1
            font.family: Style.fontMono
            font.pixelSize: root.width * 0.06
        }

        Text {
            visible: root.label !== ""
            anchors.horizontalCenter: parent.horizontalCenter
            text: (root.label + (root.unit !== "" ? " · " + root.unit : "")).toUpperCase()
            color: root.color
            font.family: Style.fontUI
            font.pixelSize: root.width * 0.04
            font.weight: Font.DemiBold
            font.letterSpacing: 0.18 * font.pixelSize
        }
    }
}
