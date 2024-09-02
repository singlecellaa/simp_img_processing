import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Universal
import Qt5Compat.GraphicalEffects

ComboBox{
    id: root
    width: 50; height: 20

    background: Rectangle{anchors.fill: parent; color: "transparent"}
    contentItem: Rectangle {
        anchors.fill: parent
        border.color: "lightGrey"
        radius: 2
        color: "white"
        NativeText {text: root.displayText; x: 5}
        MouseArea {
            id: mouseArea
            anchors.fill: parent
            cursorShape: Qt.PointingHandCursor
            onClicked: {
                if(root.popup.visible){
                    root.popup.close()
                }else{
                    root.popup.open()
                }
            }
        }
    }

    indicator: Canvas {
        anchors.left: contentItem.right
        anchors.leftMargin: -16
        y: 3
        property real scale: 0.5
        width: 24 * scale
        height: 24 * scale

        onPaint: {
            var ctx = getContext("2d");
            ctx.clearRect(0, 0, width, height);
            ctx.save(); // Save the current state of the context
            ctx.scale(scale, scale);

            ctx.beginPath();
            ctx.moveTo(4, 8);
            ctx.lineTo(12, 16);
            ctx.lineTo(20, 8);
            ctx.lineTo(18, 6);
            ctx.lineTo(12, 12);
            ctx.lineTo(6, 6);
            ctx.closePath();
            ctx.fillStyle = "grey";
            ctx.fill();
            ctx.restore(); // Restore the context to its original state
        }
    }
    popup: Popup{
        id: thePopup
        y: root.height
        width: root.width
        height: listView.count * 15

        contentItem: Item{
            anchors.fill: parent
            Rectangle{
                id: bgdRect
                anchors.fill: parent
                ListView {
                    id: listView
                    anchors.fill: parent
                    model: root.delegateModel
                    interactive: true
                    delegate: root.delegate
                }
                DropShadow{
                    anchors.fill: listView
                    horizontalOffset: 1
                    verticalOffset: 1
                    color: "#80000000"
                    source: listView
                }
            }
        }
    }
    delegate: Item {
        width: root.width
        height: 15

        Rectangle {
            anchors.fill: parent
            color: root.pressed ? "lightblue" : "white"
            NativeText { text: modelData; x: 5}
            MouseArea {
                anchors.fill: parent
                hoverEnabled: true
                onClicked: {
                    root.currentIndex = index
                    root.popup.close()
                }
                onEntered: parent.color = "#0781de"
                onExited: parent.color = "white"
            }
        }
    }
}