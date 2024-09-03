import QtQuick
import QtQuick.Controls
import ".."
import QtQuick.Layouts
import QtQuick.Dialogs
import Qt.labs.folderlistmodel

ApplicationWindow{
    id: root
    title: "扫描"
    width: 1550; height: 680
    minimumWidth: width; minimumHeight: height
    // maximumWidth: width; maximumHeight: height
    // visible: true

    property string imagePath: "../../resources/"

    Rectangle{
        anchors.fill: parent
        color: "#f2f2f0"
    }
    menuBar: Row{
        x: 10; y: 5
        spacing: 10
        height: 35
        
        MyButton{ icon__: "up_icon"; text_: "上页"}
        MyButton{ icon__: "down_icon"; text_: "下页"}

        NativeText{text: "扫描未开始"; color: "#b5792b"}
        NativeText{text: "图片显示： 扫描"; color: "#b5792b"}

        TabBar{
            id: view_tabBar
            MyButton{ icon__: "single_view_icon"; text_: "单视图"}
            MyButton{ icon__: "double_view_icon"; text_: "双视图"}
        }
        MyButton{ icon__: "manual_icon"; text_: "手动处理"}

        
        MyButton{ icon__: "full_screen_icon"; text_: "适配"}
        MyButton{ icon__: "center_in_icon"; text_: "居中"}

        Space{width: root.width - 800}
        Repeater{
            id: settings_repeater
            model: settings_model
            delegate: MyButton{ text_: model.content; icon__: model.icon; onClicked: col3Layout.currentIndex = index}
        }
        ListModel{
            id: settings_model
            ListElement{icon: "setting_icon"; content: "基本"}
            ListElement{icon: "process_icon"; content: "处理"}
            ListElement{icon: "more_icon"; content: "更多"}
        }
    }
    // menu line
    Rectangle{
        id: line
        anchors.top: menuBar.bottom; anchors.topMargin: 1
        width: parent.width; height: 1
        color: "grey"
    }
    //MAIN ROW
    Row{
        y: 3
        spacing: 2
        // FILE COLUM 1
        Column{
            id: col1
            width: 240
            spacing: 10
            //folder radio buttons
            Row{
                spacing: 15
                MyRadioButton{content: "扫描目录";  checked: true}
                MyRadioButton{content: "处理目录"; id: button2}
            }
            MyTextInput{
                id: col1TextInput
                text_: directory_listView.model.get(button2.checked).file_path // GRAND !!!
                width: parent.width - 20; height: 20
                anchors.horizontalCenter: parent.horizontalCenter
            }
            Row{
                spacing: 10
                x: 10
                Button{width: height + 10; height: 25; Icon{icon_: "down_triangle_icon.png"; imagePath: "../../resources/"; anchors.centerIn: parent}}
                Button{width: height + 10; height: 25; Icon{icon_: "up_triangle_icon.png"; imagePath: "../../resources/"; anchors.centerIn: parent}}
                Button{width: button3text.width + 10; height: 25; NativeText{id: button3text; text: "打开所在的文件夹"; anchors.centerIn: parent}}
            }
            Rectangle{
                width: parent.width - 22; height: root.height - 150
                anchors.horizontalCenter: parent.horizontalCenter; anchors.horizontalCenterOffset: -2
                border{width: 1; color: "grey"} 

                FolderListModel {
                    id: folderModel
                    folder: "./" 
                    showDirs: true
                    showFiles: true
                    nameFilters: ["*"]
                }

                TreeView {
                    id: treeView
                    width: parent.width + 20; height: parent.height
                    x: 10; y: 10
                    model: folderModel
                    property int currentIndex: -1

                    // delegate: Item {
                    //     implicitWidth: padding + label.x + label.implicitWidth + padding
                    //     implicitHeight: label.implicitHeight * 1.5

                    //     readonly property real indentation: 20
                    //     readonly property real padding: 5

                    //     // Assigned to by TreeView:
                    //     required property TreeView treeView
                    //     required property bool isTreeNode
                    //     required property bool expanded
                    //     required property int hasChildren
                    //     required property int depth
                    //     required property int row
                    //     required property int column
                    //     required property bool current

                    //     // Rotate indicator when expanded by the user
                    //     // (requires TreeView to have a selectionModel)
                    //     property Animation indicatorAnimation: NumberAnimation {
                    //         target: indicator
                    //         property: "rotation"
                    //         from: expanded ? 0 : 90
                    //         to: expanded ? 90 : 0
                    //         duration: 100
                    //         easing.type: Easing.OutQuart
                    //     }
                    //     TableView.onPooled: indicatorAnimation.complete()
                    //     TableView.onReused: if (current) indicatorAnimation.start()
                    //     onExpandedChanged: indicator.rotation = expanded ? 90 : 0

                    //     Rectangle {
                    //         id: background
                    //         anchors.fill: parent
                    //         color: row === treeView.currentRow ? palette.highlight : "black"
                    //         opacity: (treeView.alternatingRows && row % 2 !== 0) ? 0.3 : 0.1
                    //     }

                    //     Label {
                    //         id: indicator
                    //         x: padding + (depth * indentation)
                    //         anchors.verticalCenter: parent.verticalCenter
                    //         visible: isTreeNode && hasChildren
                    //         text: "▶"

                    //         TapHandler {
                    //             onSingleTapped: {
                    //                 let index = treeView.index(row, column)
                    //                 treeView.selectionModel.setCurrentIndex(index, ItemSelectionModel.NoUpdate)
                    //                 treeView.toggleExpanded(row)
                    //             }
                    //         }
                    //     }

                    //     Label {
                    //         id: label
                    //         x: padding + (isTreeNode ? (depth + 1) * indentation : 0)
                    //         anchors.verticalCenter: parent.verticalCenter
                    //         width: parent.width - padding - x
                    //         clip: true
                    //         text: model.fileName
                    //     }
                    // }

                    // delegate: Item {
                    //     width: treeView.width + 20
                    //     height: 20

                    //     Rectangle {
                    //         anchors.fill: parent
                    //         color: mouseArea.pressed ? "lightblue" : "lightGreen"

                    //         Text {
                    //             text: model.fileName
                    //             anchors.verticalCenter: parent.verticalCenter
                    //             horizontalAlignment: Text.AlignLeft
                    //             padding: 10
                    //         }
                    //         MouseArea{
                    //             id: mouseArea
                    //             anchors.fill: parent
                    //             // onClicked: treeView.currentIndex = index
                    //         }
                    //     }
                    // }

                    delegate: Row{
                        width: treeView.width; height: 30
                        spacing: 5
                        Rectangle{
                            width: 8; height: width; radius: 2; y: 4
                            color: "transparent"
                            border{width: 1; color: model.fileIsDir ? "grey" : "transparent"}
                            Icon{
                                visible: model.fileIsDir
                                icon_: treeView.isExpanded(model) ? "minus_icon.png" : "plus_icon.png"
                                imagePath: root.imagePath
                                anchors.centerIn: parent
                                width: parent.width - 2
                            }
                            MouseArea{
                                anchors.fill: parent; 
                                onClicked: {
                                    // treeView.isExpanded(model) ? treeView.collapse(model) : treeView.expand(model)
                                    treeView.toggleExpanded(model)
                                    console.log(treeView.isExpanded(model) ? "collapse" : "expand")
                                }
                            }
                        }
                        Rectangle{
                            width: 50; height: filename_text.height
                            Row{
                                spacing: 10
                                Icon{icon_: model.fileIsDir ? "file_icon.png" : "image_icon.png"; imagePath: root.imagePath; width: 15}
                                Rectangle{
                                    width: filename_text.width; height: filename_text.height
                                    NativeText{id: filename_text; text: model.fileName; color: treeView.currentIndex === index ? "white" : "black"}
                                    color: treeView.currentIndex === index ? "#3882f2" : "white"
                                }
                            }
                            MouseArea{anchors.fill: parent; onClicked: treeView.currentIndex = index}
                        }
                    }
                }
            }
        }

        Rectangle{
            width: 0.5; height: bgdImg.height
            color: "grey"
        }
        //VIEW LAYOUT 2 
        Rectangle{
            id: rect2
            width: root.width - col3Layout.width - col1.width; height: root.width - 100
            color: "transparent"
            clip: true
            Image{
                id: bgdImg
                source: imagePath + "background.png"
            }
        }
        Rectangle{
            width: 0.5; height: bgdImg.height
            color: "grey"
        }
        
        //SETTING LAYOUT COLUMN 3
        StackLayout{
            id: col3Layout
            width: 295; height: rect2.height
            y: 15
            // basic settings
            Column{
                id: col3
                // width: 280; y: 15
                spacing: 10
                // directory 
                ContentRect{
                    title: "目录"
                    width: parent.width - 10; height: 60
                    ListView{
                        id: directory_listView
                        anchors.fill: parent
                        anchors.leftMargin: 5; anchors.topMargin: 10
                        model: ListModel{
                            ListElement{name: "扫描"; file_path: ""}
                            ListElement{name: "处理"; file_path: ""}
                        }
                        delegate: Row{
                            spacing: 5
                            NativeText{text: model.name}
                            MyTextInput{id: file_path_textInput; width: 200; height: 16; text_: model.file_path}
                            Button{
                                width: 30; height: 25
                                Icon{id: file_button_icon; icon_: "file_icon.png"; anchors.verticalCenter: parent.verticalCenter; x: 5; imagePath: root.imagePath; width: 20}
                                onClicked: folderDialog.open()
                            }
                            FolderDialog{
                                id: folderDialog
                                title: "select a folder"
                                onAccepted: {
                                    file_path_textInput.text_ = String(selectedFolder).substring(8)
                                    model.file_path = String(selectedFolder).substring(8)
                                }
                            }
                        }
                    }
                }
                // scan settings
                ContentRect{
                    title: "扫描位置"
                    width: parent.width - 10; height: 190

                    Column{
                        y: 20; x: 20
                        spacing: 8
                        //设备
                        Row{
                            spacing: 10
                            NativeText{text: "设备"; width: 30}
                            MyComboBox{
                                model: []
                                width: 180; height: 16
                            }
                        }
                        // DPI
                        Row{
                            spacing: 10
                            NativeText{text: "DPI"; width: 30}
                            MyComboBox{
                                height: 16
                                model: ["72","96","100","200","300","600","1200","2400"]
                            }
                        }
                        GridView{
                            id: gridView  
                            width: parent.width; height: 50
                            model: ["幅面","单双面","位深度","颜色","格式","压缩算法"]
                            cellWidth: 100; cellHeight: 20
                            delegate: Row{
                                spacing: index % 2 ? 10 : 0
                                NativeText{text: modelData; width: 45}
                                MyComboBox{
                                    height: 16
                                    model: gridView.gridView_model[index]
                                }
                            }
                            property var size_model: ["A4","A3","A2"]
                            property var sing_doub_view_model: ["单面","双面"]
                            property var bit_depth_model: ["1","8","24"]
                            property var color_system_model: ["B/W","灰度","RGB"]
                            property var extension_model: ["Jpg","Tif"]
                            property var compression_algorithm_model: ["JPEG","JPEG-2000"]
                            property var gridView_model: [size_model,sing_doub_view_model,bit_depth_model,color_system_model, extension_model, compression_algorithm_model]
                        }
                        //jpg quality
                        Row{
                            spacing: 10
                            NativeText{text: "jpg质量"}
                            MySlider{
                                id: quality_slider
                            }
                            NativeText{text: Math.round(quality_slider.value)}
                        }
                        MyCheckBox{text_: "使用扫描仪软件界面"; checked: false; anchors.horizontalCenter: parent.horizontalCenter}
                    }
                }
                // file naming
                ContentRect{
                    title: "文件命名"
                    width: parent.width - 10; height: 225
                    Column{
                        x: 5; y: 10
                        spacing: 10
                        Row{
                            spacing: 10
                            NativeText{text: "文件夹名"}
                            MyTextInput{color: "white"; width: 200; height: 18}
                        }
                        MyCheckBox{text_: "建立子目录（以/或\\为分隔符）"; x: 30}
                        NativeText{text: "文件名"}
                        Row{
                            x: 10
                            spacing: 10
                            NativeText{text: "前缀"}
                            MyTextInput{color: "white"; width: 130; height: 18}
                        }
                        Row{
                            x: 10
                            spacing: 10
                            NativeText{text: "起始码"}
                            MyTextInput{color: "white"; width: 60; height: 18}
                            Space{}
                            NativeText{text: "编码长度"}
                            MyTextInput{color: "white"; width: 60; height: 18}
                        }
                        Row{
                            x: 10
                            spacing: 10
                            NativeText{text: "后缀"}
                            MyTextInput{color: "white"; width: 130; height: 18}
                        }
                        Row{
                            NativeText{text: "完整示例"}
                            MyTextInput{text_: "D:\\下载\\TrialVersion\\TrialVersion\\Process\\000001.jpg"; width: 200; height: 50; wrap_mode: TextInput.WrapAnywhere}
                        }
                    }
                }
                NativeText{text: "处理：无"; color: "green"; x: 10}
                Space{height: 10}
                NativeText{text: "未开始处理"; color: "#b5792b"; x: 10}
                Space{height: 5}
                Row{
                    x: 10; spacing: 5
                    Repeater{
                        model: ["扫描","插扫","替扫"]
                        delegate: Button{
                            width: 50; height: 35
                            NativeText{text: modelData; anchors.centerIn: parent}
                        }
                    }
                }
            }
            // processing settings
            Column{
                spacing: 5
                NativeText{text: "执行顺序从上至下"; x: 15}

                HorizontalLine{padding: 20}
                SettingsRow{text__: "去底色"; x: 15}
                HorizontalLine{padding: 20}

                Repeater{
                    model: ["去黑底","去黑边","去装订孔","去污点"]
                    SettingsRow{text__: modelData; x: 15}
                }

                HorizontalLine{padding: 20}
                SettingsRow{text__: "倾斜校正"; x: 15}
                HorizontalLine{padding: 20}

                Repeater{
                    model: ["居中","根据彩色背景切四个边","白色背景边"]
                    SettingsRow{text__: modelData; x: 15}
                }

                HorizontalLine{padding: 20}
                SettingsRow{text__: "自动对比度"; x: 15}
                HorizontalLine{padding: 20}

                Repeater{
                    model: ["去除红色印章（白纸黑字）","加强红色印章（白纸黑字）"]
                    SettingsRow{text__: modelData; x: 15}
                }

                HorizontalLine{padding: 20}

                Repeater{
                    model: ["删除空白页","修改背景色","按文字方向旋正(90,180,270度)","固定输出尺寸"]
                    SettingsRow{text__: modelData; x: 15}
                }
            }
            // more settings
            Column{
                ContentRect{
                    title: "关闭扫描对话框后"
                    width: parent.width - 20
                    Column{
                        x: 20; y: 20
                        spacing: 15
                        MyCheckBox{text_: "断开扫描设备连接"}
                        MyCheckBox{text_: "停止图像处理"}
                    }
                }
            }
        }
    }
}