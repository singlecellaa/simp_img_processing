import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Universal

Rectangle{
    id: root
    width: 400
    height: 25
    property string text_: ""
    color: "transparent"
    border.width: 0.5; border.color: "white"
    TextInput{
        id: textInput 
        anchors.fill: parent
        anchors.margins: 0
        NativeText{
            x: 3
            text: text_
            font.pointSize: 8
            width: root.width - 10
            wrapMode: Text.Wrap
        }
    }
    Rectangle{
        anchors.bottom: parent.bottom
        height: textInput.activeFocus ? 2 : 0.8
        width: parent.width
        color: textInput.activeFocus ? "#066ed6" : "grey"
    }
}