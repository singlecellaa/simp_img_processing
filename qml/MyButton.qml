import QtQuick
import QtQuick.Controls

Button{
    id: root
    property string icon__
    property string imagePath: "../resources/"
    property string text_: ""

    height: 30; width: 25 + text.width + 10
    Row{
        x: 10; y: 2.5
        spacing: 4
        Icon{id: icon; icon_: icon__; width: 15; y: 5}
        Text{
            id: text
            text: text_
            y: 4
            renderType: Text.NativeRendering
        }
    }
}