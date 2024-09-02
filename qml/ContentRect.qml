import  QtQuick

Rectangle{
    id: root
    property string title
    TextRect{theText: root.title}
    width: parent.width - 80; height: 160
    anchors.horizontalCenter: parent.horizontalCenter
    color: "transparent"
    border.width: 1; border.color: "lightGrey"
}