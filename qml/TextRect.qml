import QtQuick

Rectangle{
    id: root
    property string theText
    x: 7; y: -7
    width: text.width; height: text.height
    color: "#f2f2f0"
    Text{
        id: text
        text: theText
        renderType: Text.NativeRendering
    }
}