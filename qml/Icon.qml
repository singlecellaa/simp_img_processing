import QtQuick

Image{
    property string imagePath: "../resources/"
    property string icon_
    width: 25
    height: width
    source: imagePath + icon_
}