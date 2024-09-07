import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import ".."

ApplicationWindow{
    title: "批量操作设置"
    id: root
    width: 1250; height: 680
    minimumWidth: width; minimumHeight: height
    maximumWidth: width; maximumHeight: height
    property string imagePath: "../../resources/"

    menuBar: Rectangle{
        width: root.width; height: 35
        color: "transparent"
        Row{
            x: 10; spacing: 10
            MyButton{icon__: "setting_icon"; text_: "设置"}
            MyButton{icon__: "preview_icon"; text_: "去底色预览"}
            Row{
                spacing: 20
                MyButton{icon__: "left_arrow_icon"; text_: "上一页";
                    onClicked: st.currentIndex = (st.currentIndex + st.count - 1) % st.count
                }
                Text{color: "#b5792b"; font{pointSize: 15; weight: Font.DemiBold} y: 2; text: (st.currentIndex + 1)+ "/" + st.count}
                MyButton{icon__: "right_arrow_icon"; text_: "下一页"
                    onClicked: st.currentIndex = (st.currentIndex + st.count + 1) % st.count
                }
            }
            Space{width: 400}
            Row{
                spacing: 10
                MyButton{icon__: "save_icon"; text_: "保存设置"}
                MyButton{icon__: "restore_icon"; text_: "恢复默认"}
            }
        }
    }
    Rectangle{width: root.width; height: 1; color: "lightGrey"}
    StackLayout{
        id: st
        y: 10
        Row{
            Column{
                width: root.width / 3
                ContentRect{
                    title: "去底色【 1 】"
                    text_color__: "#23c423"; font_weight__: Font.DemiBold; pointSize__: 11
                    hori_padding_: 20; border_color_: "#b5792b"
                    height: root.height - menuBar.height - 15
                    Column{
                        y: 10; x: 10
                        spacing: 15
                        MyCheckBox{text_: "去底色"}
                        Repeater{
                            model: ListModel{
                                ListElement{content: "亮度: "}
                                ListElement{content: "对比度: "}
                                ListElement{content: "调暗: "}
                            }
                            delegate: Row{
                                spacing: 5
                                NativeText{text: model.content; width: 50}
                                MySlider{id: slider1_1_up; width: root.width/3 - 210; handle_width_: 12; handle_height_: 22}
                                Text{text: Math.round(slider1_1_up.value); width: 30}
                                Repeater{
                                    model: ["minus_icon.png", "plus_icon.png"]
                                    Button{
                                        width: 25; height: width
                                        Icon{icon_: modelData; imagePath: root.imagePath; width: 15; anchors.centerIn: parent}
                                        onClicked: slider1_1_up.value += 2 * index - 1
                                    }
                                }
                            }
                        }
                        Column{
                            width: parent.width; spacing: 2
                            Button{
                                width: 60; height: 28; x: parent.width - width
                                NativeText{text: "原图"; anchors.centerIn: parent}
                            }
                            NativeText{text: "处理图片类型"}
                            Row{
                                spacing: 20; x: 20
                                MyRadioButton{text_: "仅黑白(8位、1位)"; width: 120}
                                MyRadioButton{text_: "所有的(包括24位)"; checked: true}
                            }
                            Space{height: 5}
                            NativeText{text: "彩色图片的处理: "}
                            Row{
                                spacing: 20; x: 20
                                MyRadioButton{text_: "尽量保持原图色彩"; width: 120; checked: true}
                                MyRadioButton{text_: "按\"彩色策略\"进行去底色"}
                            }
                            Space{height: 5}
                            NativeText{text: "彩色策略"}
                            Column{
                                x: 20; spacing: 15
                                GridView{
                                    model: ["直接处理","红色部分不变，其他转灰度","全转成灰度","彩色部分不去色，其他转灰度"]
                                    width: parent.width; height: 40
                                    cellWidth: width/2; cellHeight: 25
                                    delegate: MyRadioButton{text_: modelData}
                                }
                                NativeText{text: "大于一下参数时视为有用的彩色元素"}
                                Row{
                                    spacing: 20
                                    Repeater{
                                        model: ListModel{
                                            ListElement{content: "色差[1,100]"; value: "25"}
                                            ListElement{content: "饱和度[0,1]"; value: "0.15"}
                                        }
                                        Row{
                                            spacing: 10
                                            NativeText{text: model.content}
                                            MyTextInput{text_: model.value; width: 40}
                                        }
                                    }
                                }
                                Row{
                                    spacing: 5
                                    NativeText{text: "彩色辐射范围[0.6]"; width: 120}
                                    MyTextInput{text_: " 0.1"; width: 40}
                                    NativeText{text: "毫米"}
                                }
                            }
                            NativeText{text: "插图和相片:"}
                            Space{height: 10}
                            Column{
                                x: 20; spacing: 10
                                Row{
                                    spacing: 10
                                    MyComboBox{
                                        model: ["都去底色","相片不去底色，插图去底色","相片插图都不去底色"]
                                        width: 150
                                        currentIndex: 2
                                    }
                                    Space{width: 10}
                                    NativeText{text: "检测笔画宽度"}
                                    MyComboBox{
                                        model: ["0","5","8","12"]
                                        currentIndex: 1
                                    }
                                }
                                NativeText{text: "下面2个为0插图不变，调节插图会减淡"; }
                                Repeater{
                                    model: ListModel{
                                        ListElement{content: "插图量度:    "; from: 0; to: 100; value: 0}
                                        ListElement{content: "插图对比度:  "; from: -50; to: 0; value: 0}
                                    }
                                    Row{
                                        NativeText{text: model.content}
                                        MySlider{id: slider1_1_down; from: model.from; to: model.to; value: model.value}
                                        NativeText{text: Math.round(slider1_1_down.value)}
                                    }
                                }
                            }
                        }
                    }
                }
            }
            Rectangle{width: 1; height: root.height-menuBar.height; color: "lightGrey"}
            Column{
                width: root.width / 3
                ContentRect{
                    title: "自动对比度【 2 】"
                }
                ContentRect{
                    title: "去除在黑色背景板上扫的图片的黑边"
                }
                ContentRect{
                    title: "去黑边【 4 】"
                }
                NativeText{text: "中括号【】中的数字表示操作所执行的顺序，数字小的先执行"; color: "#b5792b"}
            }
            Rectangle{width: 1; height: root.height - menuBar.height; color: "lightGrey"}
            Column{
                width: root.width / 3
                ContentRect{
                    title: "校正【 5 】"
                }
                ContentRect{
                    title: "内容居中【 6 】"
                }
                ContentRect{
                    title: "白色背景切白边【 7 】"
                }
            }
        }
        Row{
            Column{
                width: root.width / 3
                ContentRect{
                    title: "根据背景色切4个边(选中的颜色的区域不切掉)【8】"
                }
                ContentRect{
                    title: "去装订孔(黑或白色的装订孔)【9】"
                }
            }
            Rectangle{width: 1; height: root.height-menuBar.height; color: "lightGrey"}
            Column{
                width: root.width / 3
                ContentRect{
                    title: "去污点(处理全图区域)【10】"
                }
                ContentRect{
                    title: "去除红色印章【11】"
                }
                ContentRect{
                    title: "加强红色印章【9】"
                }
            }
            Rectangle{width: 1; height: root.height-menuBar.height; color: "lightGrey"}
            Column{
                width: root.width / 3
                ContentRect{
                    title: "删除空白页【12】"
                }
                ContentRect{
                    title: "修改背景色【13】"
                }
                ContentRect{
                    title: "按文字方向旋正【14】"
                }
            }
        }
        Row{
            Column{
                width: root.width / 3
                ContentRect{
                    title: "用白色填充边【紧接2】"
                }
                ContentRect{
                    title: "修改DPI【15】"
                }
                ContentRect{
                    title: "输出尺寸【16】"
                }
            }
            Column{
                width: root.width / 3
                ContentRect{
                    title: "文件保存【17】"
                }
            }
        }
    }
}