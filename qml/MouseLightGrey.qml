import QtQuick
import QtQuick.Controls

MouseArea{
    property color darker_color: Qt.lighter("lightGrey",1.1)
    property color default_color: "white"
    anchors.fill: parent
    hoverEnabled: true
    onEntered: parent.color = darker_color
    onExited: parent.color = default_color
}