//MyColorDialog.qml
import QtQuick
import QtQuick.Controls.Universal

// import QtQuick.Dialogs
import "qrc:/qt-project.org/imports/QtQuick/Dialogs/quickimpl/qml/+Universal" as UniversalDialog

// ColorDialog{
UniversalDialog.ColorDialog{
    id: root
    // options: ColorDialog.DontUseNativeDialog
    property int red_: 255
    property int green_: 255
    property int blue_: 255

    onAccepted: {
        root.red_   = Math.round(color.r * 255)
        root.green_ = Math.round(color.g * 255)
        root.blue_  = Math.round(color.b * 255)
    }
}