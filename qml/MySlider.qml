import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Universal

Slider{
    id: root
    from: 0; to: 100
    value: 50
    width: 150; height: 20
    background: Rectangle{anchors.fill: parent; color: "transparent"}
    handle: Rectangle {
        implicitWidth: 8; implicitHeight: 15
        x: root.value
        color: root.pressed ? "grey" : "#066ed6"
    }
    contentItem: Rectangle {
        anchors.fill: parent
        color: "transparent"
        Rectangle {
            anchors.verticalCenter: parent.verticalCenter
            width: 100; height: 5
            color: Qt.lighter("lightGrey",1.1)
            border{color: "lightGrey"; width: 1}
        }
    }
}