import QtQuick
import QtQuick.Controls

Row{
    id: root
    property string text__
    signal send()
    
    spacing: 20
    MyCheckBox{text_: text__; width: 180; checked: false}
    Button{
        id: button
        width: 40; height: 25
        NativeText{text: "设置"; anchors.centerIn: parent}
        onClicked: send()
    }
}