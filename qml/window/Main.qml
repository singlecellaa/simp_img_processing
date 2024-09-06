import QtQuick
import QtQuick.Controls
import ".."
import QtQuick.Dialogs

ApplicationWindow{
    id: root
    width: 700
    height: 700
    maximumWidth: 700; minimumWidth: 700
    maximumHeight: 700; minimumHeight: 700
    visible: true
    title: "档案书籍文件扫描影响处理系统"

    property string imagePath: "../../resources/"
    Rectangle{
        anchors.fill: parent
        color: "#f2f2f0"
    }
    menuBar: Rectangle{
        width: parent.width; height: 20
        Row{
            Rectangle{
                width: 40
                height: 20
                NativeText{text: "扫描"; anchors.centerIn: parent; font.weight: Font.Medium}
                MouseLightGrey{onClicked: scanWindow.visible = true}
            }
            //menu row list
            ListView{
                id: menuRowList
                height: 20
                width: 200
                interactive: false
                orientation: ListView.Horizontal
                model: ["更多功能","帮助"]
                delegate: Rectangle{
                    id: menuRect
                    width: menuText.width + 10
                    height: 20
                    NativeText{id: menuText; text: modelData; anchors.centerIn: parent; font.weight: Font.Medium}
                    MouseLightGrey{onClicked: {topMenu.open()}}
                    Menu{
                        id: topMenu
                        y: menuRect.height
                        height: menuItemList.height
                        width: 200
                        ListView{
                            id: menuItemList
                            width: topMenu.width
                            height: 27 * count
                            model: menuRowList.menuModels[index]
                            delegate: Rectangle{
                                anchors.horizontalCenter: parent.horizontalCenter
                                width: topMenu.width
                                height: 27
                                Row{
                                    x: 4
                                    y: 3
                                    spacing: 10
                                    Icon{icon_: model.icon; imagePath: root.imagePath}
                                    Text {text: model.content; y: 3}
                                }
                                MouseLightGrey{}
                            }
                        }
                    }
                }
                ListModel{
                    id: func_model
                    ListElement{icon: "diagnosis_icon.png"; content: "测试"}
                    ListElement{icon: "file_icon.png";      content: "求两个文件夹的差"}
                    ListElement{icon: "seal_icon.png";      content: "加归档印章"}
                    ListElement{icon: "chart_icon.png";     content: "幅面统计"}
                    ListElement{icon: "settings_icon.png";  content: "配置"}
                }
                ListModel{
                    id: help_model
                    ListElement{icon: "buy_icon.png";           content: "购买"}
                    ListElement{icon: "info_icon.png";          content: "版本信息"}
                    ListElement{icon: "customization_icon.png"; content: "功能定制"}
                }
                property var menuModels: [func_model, help_model]
            }
        }
    }
    
    //MAIN COLUMN
    Column{
        id: main_column
        y: 40
        spacing: 30
        width: parent.width
        //choose file path
        ContentRect{
            id: rect1
            title: "文件目录选择"
            Column{
                y: 40; x: 25
                spacing: 10
                Row{
                    spacing: 15
                    MyRadioButton{id: origin_button; content: "保存到原目录"; checked: true}
                    MyRadioButton{id: new_button;    content: "保存到新目录"}
                    MyCheckBox{text_: "包含子目录"}
                    MyCheckBox{text_: "全部重新处理"}
                    MyCheckBox{text_: "自动检测新文件"; checked: false}
                    
                }
                Repeater{
                    id: directory_repeater
                    model: ["要处理的目录","保存到目录"]
                    Row{
                        spacing: 15
                        visible: index === 0 || (index === 1 && new_button.checked)
                        Text{text: modelData + ": "; width: 80; renderType: Text.NativeRendering}
                        MyTextInput{id: file_path_textInput}
                        Button{
                            width: 60; height: 30
                            Icon{id: file_button_icon; icon_: "file_icon.png"; anchors.verticalCenter: parent.verticalCenter; x: 5; imagePath: root.imagePath}
                            Text{anchors.left: file_button_icon.right; text: "打开"; anchors.verticalCenter: parent.verticalCenter}
                            onClicked: folderDialog.open()
                        }
                        FolderDialog{
                            id: folderDialog
                            title: "select a folder"
                            onAccepted: file_path_textInput.text_ = String(selectedFolder).substring(8)
                        }
                    }
                }
            }
        }

        //choose operation and settings
        ContentRect{
            id: rect2
            title: "操作选择和设置"
            height: 300
            
            Column{
                x: 20; y: 20
                spacing: 10
                Text{text: "常用操作："; renderType: Text.NativeRendering}
                Row{
                    x: 20
                    spacing: 20
                    MyCheckBox{text_: "倾斜校正"}
                    MyCheckBox{text_: "去底色"}
                }
                Text{text: "更多操作: "; renderType: Text.NativeRendering}
                Text{text: "当前无选中"; renderType: Text.NativeRendering; color: "lightGreen"; x: 20}
                Space{height: 10}
                Row{
                    spacing: 20
                    Text{text: "并发处理张数: "; renderType: Text.NativeRendering}
                    MyComboBox{
                        currentIndex: 4
                        model: ["1","2","4","6","8"]
                    }
                }
                Space{height: 10}
                Text{
                    text: "<a href='#'>批量处理设置 (去底色、校正、去黑边、装订孔、居中、切边、印章......)<a/>"
                    renderType: Text.NativeRendering
                    textFormat: Text.RichText
                    MouseArea{anchors.fill: parent; onClicked: settingsWindow.visible = true; cursorShape: Qt.PointingHandCursor}
                }
            }
        }
    }
    Text{
        anchors.top: main_column.bottom; anchors.topMargin: 10
        text: "<a href='#'>进入手动处理</a>"
        renderType: Text.NativeRendering
        textFormat: Text.RichText
        x: 40
    }
    Button{
        width: 100; height: 70
        anchors.right: parent.right; anchors.rightMargin: 20
        anchors.bottom: parent.bottom; anchors.bottomMargin: 20
        Row{
            anchors.centerIn: parent
            Icon{icon_: "start_icon.png"; imagePath: root.imagePath}
            Text{text: "开始处理"; renderType: Text.NativeRendering; y: 4}
        }
    }

    ScanWindow{id: scanWindow; onSend: settingsWindow.visible = true}
    SettingsWindow{id: settingsWindow}
}