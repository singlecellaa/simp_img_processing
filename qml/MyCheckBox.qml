import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Universal

CheckBox {
    id: root
    property string text_
    width: indicator.width + theText.width
    height: 15
    NativeText{id: theText; text: root.text_; anchors.left: indicator.right; anchors.leftMargin: 3; y: 7}
    checked: true
    indicator: Rectangle {
        width: 13; height: width
        x: 5; y: 8
        color: root.checked ? "#066ed6":"transparent"
        border.width: 1; border.color: root.checked ? "transparent":"grey"
        radius: 2
        Canvas {
            id: canvas
            anchors.fill: parent
            visible: root.visible
            onPaint: {
                var ctx = getContext("2d");
                ctx.clearRect(0, 0, width, height);

                ctx.beginPath();
                ctx.moveTo(width * 0.2, height * 0.5);
                ctx.lineTo(width * 0.4, height * 0.7);
                ctx.lineTo(width * 0.8, height * 0.3);
                ctx.lineWidth = 2;
                ctx.strokeStyle = "white";
                ctx.stroke();
                ctx.closePath();
            }
        }
    }
}