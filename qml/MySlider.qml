import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Universal

Slider{
    id: root
    from: 0; to: 100
    value: 50
    width: 150; height: 20
    property real hori_scale_: 0.9
    property int handle_width_: 8
    property int handle_height_: 15
    background: Rectangle{anchors.fill: parent; color: "transparent"}
    handle: Rectangle {
        implicitWidth: handle_width_; implicitHeight: handle_height_
        x: (root.width - implicitWidth) * root.position * hori_scale_
        color: root.pressed ? "grey" : "#066ed6"
    }
    contentItem: Rectangle {
        anchors.fill: parent
        color: "transparent"
        Rectangle {
            anchors.verticalCenter: parent.verticalCenter
            width: root.width * hori_scale_; height: 5
            color: Qt.lighter("lightGrey",1.1)
            border{color: "lightGrey"; width: 1}
        }
    }
}