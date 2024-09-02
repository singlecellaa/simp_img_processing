import QtQuick
import QtQuick.Controls

Row{
    property string text__
    spacing: 20
    MyCheckBox{text_: text__; width: 180; checked: false}
    Button{
        width: 40; height: 25
        NativeText{text: "设置"; anchors.centerIn: parent}
    }
}