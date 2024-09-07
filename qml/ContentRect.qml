import  QtQuick

Rectangle{
    id: root
    property string title
    property string border_color_: "lightGrey"
    property string text_color__: "black"
    property int pointSize__: 10 
    property int font_weight__: Font.Normal
    property int hori_padding_: 80
    TextRect{text_: root.title; text_color_: text_color__; pointSize_: pointSize__; font_weight_: font_weight__}
    width: parent.width - hori_padding_; height: 160
    anchors.horizontalCenter: parent.horizontalCenter
    color: "transparent"
    border.width: 1; border.color: border_color_
}