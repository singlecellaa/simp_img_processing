import QtQuick

Rectangle{
    id: root
    property string text_
    property string text_color_: "black"
    property int pointSize_: 10
    property int font_weight_: Font.Normal
    x: 7; y: -7
    width: text.width; height: text.height
    color: "#f2f2f0"
    Text{
        id: text
        text: text_
        color: text_color_
        font{pointSize: pointSize_; weight: font_weight_}
        renderType: Text.NativeRendering
    }
}