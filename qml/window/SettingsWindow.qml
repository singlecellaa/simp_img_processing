import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import ".."
import QtQuick.Dialogs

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
    Rectangle{width: root.width; height: 1; color: "grey"}
    StackLayout{
        id: st
        Row{
            // column 1-1
            Column{
                width: root.width / 3; y: 10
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
                                            MyTextInput{text_: model.value; width: 40; height: 20; color: "white"}
                                        }
                                    }
                                }
                                Row{
                                    spacing: 5
                                    NativeText{text: "彩色辐射范围[0.6]"; width: 120}
                                    MyTextInput{text_: " 0.1"; width: 40; height: 20; color: "white"}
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
            Rectangle{width: 1; height: root.height-menuBar.height; color: "grey"}
            // column 1-2
            Column{
                width: root.width / 3; y: 10
                spacing: 15
                ContentRect{
                    title: "自动对比度【 2 】"
                    height: 90
                    hori_padding_: 60
                    pointSize__: 11; font_weight__: Font.Medium
                    Column{
                        y: 10
                        NativeText{text: "和PS一样的功能，用于某些场景让文字清晰"; x: 20}
                        MyCheckBox{text_: "自动对比度"; x: 16; height: 35}
                        Row{
                            x: 40; spacing: 60
                            Repeater{
                                model: ["阴影剪贴","高光剪贴"]
                                Row{
                                    spacing: 10
                                    NativeText{text: modelData}
                                    MyTextInput{text_: "0.1"; width: 30; color: "white"; height: 20}
                                    NativeText{text: "%"}
                                }
                            }
                        }
                    }
                }
                ContentRect{
                    title: "去除在黑色背景板上扫的图片的黑边【 3 】"
                    hori_padding_: 60
                    pointSize__: 11; font_weight__: Font.Medium
                    Column{
                        width: parent.width; height: 75; y: 10
                        spacing: 7
                        MyCheckBox{text_: "去除黑色背景板"; x: 15}
                        Space{height: 10}
                        Repeater{
                            model: ListModel{
                                ListElement{content: "黑色阈值小于"; value: "128"; unit: "范围[0,254]"}
                                ListElement{content: "检测宽度:"; value: "2.0"; unit: "毫米"}
                                ListElement{content: "辐射范围([0,20]):"; value: "5"; unit: "像素"}
                            }
                            Row{
                                x: 20; spacing: 10
                                NativeText{text: model.content; width: 100}
                                MyTextInput{text_: model.value; width: 40; height: 20; color: "white"}
                                NativeText{text: model.unit}
                            }
                        }
                        MyCheckBox{text_: "彩色像素也算黑底"; x: parent.width / 2 - 55}
                    }
                }
                ContentRect{
                    title: "去黑边【 4 】"
                    hori_padding_: 60
                    pointSize__: 11; font_weight__: Font.Medium
                    height: 300
                    Column{
                        id: black_edge_column
                        y: 10
                        spacing: 9
                        MyCheckBox{text_: "去黑边"; x: 15}
                        Repeater{
                            model: ListModel{
                                ListElement{content: "黑色阈值小于"; value: "128"; unit: "范围[0,254]"}
                                ListElement{content: "辐射:";       value: "5";   unit: "像素"}
                            }
                            Row{
                                x: 20
                                spacing: 10
                                NativeText{text: model.content; width: 100}
                                MyTextInput{text_: model.value; width: 50; height: 20; color: "white"}
                                NativeText{text: model.unit}
                            }
                        }
                        Repeater{
                            model: ListModel{
                                ListElement{content: "黑边类型"; cur_idx: 1}
                                ListElement{content: "文本位置"; cur_idx: 0}
                            }
                            Row{
                                x: 20
                                NativeText{text: model.content; width: 108}
                                MyComboBox{
                                    currentIndex: cur_idx
                                    model: black_edge_column.blackEdgeModels[index]
                                    width: 180
                                }
                            }   
                        }
                        property var blackEdgeModel: ["除文字以外的所有","比较大的黑边"]
                        property var textPositionModel: ["自动判断","除4个边以外的区域"]
                        property var blackEdgeModels: [blackEdgeModel, textPositionModel]
                        NativeText{text: "黑边位置(%宽或高)"; x: 20}
                        Row{
                            x: 70
                            spacing: 15
                            Repeater{
                                model: ["左","右","上","下"]
                                Row{
                                    spacing: 5
                                    NativeText{text: modelData}
                                    MyTextInput{text_: "10"; width: 30; height: 20; color: "white"}
                                }
                            }
                        }
                        Row{
                            x: 20
                            spacing: 10
                            NativeText{text: "忽略死角的页码区域"}
                            Space{width: 20}
                            MyTextInput{text_: "0"; width: 30; height: 20; color: "white"}
                            NativeText{text: "%宽或高"}
                        }
                        Repeater{
                            model: ["忽略骑缝章(红色)","生成对比图片"]
                            MyCheckBox{text_: modelData; x: 80}
                        }
                    }
                }
                NativeText{text: "中括号【】中的数字表示操作所执行的顺序，数字小的先执行"; color: "#b5792b"; x: 20; font.pointSize: 10}
            }
            Rectangle{width: 1; height: root.height - menuBar.height; color: "grey"}
            // column 1-3
            Column{
                spacing: 10
                width: root.width / 3; y: 10
                ContentRect{
                    title: "校正【 5 】"
                    text_color__: "#23c423"; font_weight__: Font.DemiBold; pointSize__: 11
                    hori_padding_: 40; border_color_: "#b5792b"
                    height: 265
                    Column{
                        y: 10
                        spacing: 5
                        MyCheckBox{text_: "校正"; x: 20; height: 30}
                        Row{
                            x: 20
                            NativeText{text: "校正方法"; width: 150}
                            MyComboBox{
                                model: ["校正方法1(推荐)","校正方法2","校正方法3","校正方法4(按直线)"]
                                width: 130
                            }
                        }
                        MyCheckBox{text_: "失败时自动尝试其他方法"; x: 175; height: 30}
                        Row{
                            x: 20
                            NativeText{text: "支持旋转角度范围"; width: 150}
                            MyComboBox{
                                model: ["-5度到5度(推荐)","-15度到15度","-30度到30度"]
                                width: 130
                            }
                        }
                        Repeater{
                            model: ListModel{
                                ListElement{content: "旋转填充底色"; button1: "白色"; button2: "黑色"}
                                ListElement{content: "哪种排版方向更多"; button1: "横向文字"; button2: "竖向文字"}
                            }
                            Row{
                                x: 20
                                NativeText{text: model.content; width: 145}
                                MyRadioButton{text_: model.button1; width: 80}
                                MyRadioButton{text_: model.button2}
                            }
                        }
                        Row{
                            x: 20
                            NativeText{text: "校正后宽高: "; width: 145}
                            MyCheckBox{text_: "保持原图宽高"}
                        }
                        Space{height: 5}
                        Row{
                            x: 20
                            spacing: 20
                            NativeText{text: "分栏"; width: 120}
                            MyRadioButton{text_: "无或其他"}
                            MyRadioButton{text_: "等分两栏"}
                        }
                    }
                }
                ContentRect{
                    title: "内容居中【 6 】"
                    height: 145; hori_padding_: 40
                    Column{
                        y: 10
                        x: 15
                        spacing: 12
                        MyCheckBox{text_: "内容居中"}
                        Repeater{
                            model: ListModel{
                                ListElement{direction: "横"; content: "高"}
                                ListElement{direction: "竖"; content: "宽"}
                            }
                            Row{
                                x: 20
                                MyCheckBox{text_: direction + "向居中"; width: 100}
                                Row{
                                    y: 8
                                    NativeText{text: "有效像素大于"}
                                    MyTextInput{text_: "2.0"; height: 20; width: 40; color: "white"}
                                    NativeText{text: "  %" + content + "为内容[0.1,50]"}
                                }
                            }
                        }
                        Row{
                            x: 25
                            NativeText{text: "检测对象"; y: 5}
                            MyRadioButton{text_: "所有"; width: 80}
                            MyRadioButton{text_: "等分两栏"}
                        }
                    }
                }
                ContentRect{
                    title: "白色背景切白边【 7 】"
                    height: 175; hori_padding_: 40
                    Column{
                        y: 10
                        x: 15
                        spacing: 15
                        MyCheckBox{text_: "白色背景切白色边"}
                        Row{
                            NativeText{text: "有效像素大于"; width: 130}
                            MyTextInput{text_: "2.0"; height: 20; color: "white"; width: 30}
                            NativeText{text: "  %宽或高为内容[0.1,80]"}
                        }
                        Row{
                            NativeText{text: "阈值: "; width: 130}
                            MyComboBox{
                                model: ["自动","固定值"]
                                width: 100
                            }
                            NativeText{text: "     小于"}
                            MyTextInput{text_: "128"; height: 20; width: 40; color: "white"}
                            NativeText{text: "是内容"}
                        }
                        Row{
                            NativeText{text: "保留边距的单位: "; width: 130}
                            MyComboBox{
                                model: ["像素","毫米"]
                                width: 100
                            }
                        }
                        Row{
                            x: 50
                            spacing: 15
                            Repeater{
                                model: ["左","右","上","下"]
                                Row{
                                    spacing: 5
                                    NativeText{text: modelData}
                                    MyTextInput{text_: "10"; width: 40; height: 20; color: "white"}
                                }
                            }
                        }
                    }
                }
            }
        }
        Row{
            // column 2-1
            Column{
                width: root.width / 3; y: 18
                spacing: 35
                ContentRect{
                    title: "根据背景色切4个边(选中的颜色的区域不切掉)【 8 】"
                    pointSize__: 11
                    font_weight__: Font.Medium
                    hori_padding_: 40
                    height: 230
                    Column{
                        width: parent.width
                        y: 20; x: 10
                        spacing: 5
                        MyCheckBox{text_: "根据背景色切4个边"}
                        GridView{
                            x: 20
                            width: parent.width - 40
                            height: 80
                            cellHeight: 25; cellWidth: 80
                            flow: GridView.FlowTopToBottom
                            model: ["红","青","白","黄","蓝","黑","绿","紫"]
                            delegate: MyCheckBox{
                                text_: modelData
                            }
                        }
                        Row{
                            spacing: 10
                            NativeText{text: "保留边距"; width: 130}
                            MyTextInput{text_: "0.0"; width: 30; height: 20; color: "white"}
                            MyComboBox{
                                model: ["像素","毫米"]
                            }
                        }
                        Repeater{
                            model: ListModel{
                                ListElement{content: "选中颜色像素"; quantity: "宽或高"; operation: "切掉[0.1,100]"}
                                ListElement{content: "切边后面积"; quantity: "圆面积"; operation: "放弃处理"}
                            }
                            Row{
                                spacing: 10
                                NativeText{text: content + "小于"; width: 120}
                                MyTextInput{text_: "50.0"; width: 30; height: 20; color: "white"}
                                NativeText{text: "%" + quantity + operation}
                            }
                        }
                        MyCheckBox{text_: "白色背景的图片跳过"; x: 20}
                    }
                }
                ContentRect{
                    title: "去装订孔(黑或白色的装订孔)【 9 】"
                    pointSize__: 11
                    font_weight__: Font.Medium
                    hori_padding_: 40
                    height: 355
                    Column{
                        y: 20
                        spacing: 15
                        MyCheckBox{text_: "去除装订孔(正确率较低，有可能破坏内容)"; x: 15}
                        NativeText{text: "检测的范围(单位：%宽或高): "; x: 20}
                        Row{
                            x: 50
                            spacing: 15
                            Repeater{
                                model: ["左","右","上","下"]
                                Row{
                                    spacing: 5
                                    NativeText{text: modelData}
                                    MyTextInput{text_: "10"; width: 40; color: "white"}
                                }
                            }
                        }
                        Repeater{
                            model: ListModel{
                                ListElement{content: "面积范围"; from: "2"; to: "100"; unit: "平方毫米"}
                                ListElement{content: "装订孔阈值"; from: "0"; to: "128"; unit: "范围[0,255]"}
                            }
                            Row{
                                x: 20
                                spacing: 20
                                NativeText{text: content; width: 100}
                                MyTextInput{text_: from; width: 40; color: "white"}
                                NativeText{text: "到"}
                                MyTextInput{text_: to; width: 40; color: "white"}
                                NativeText{text: unit}
                            }
                        }
                        Row{
                            x: 20
                            spacing: 10
                            NativeText{text: "填充颜色"; width: 110}
                            MyComboBox{
                                model: ["自动","白色"]
                            }
                            Space{width: 10}
                            NativeText{text: "装订孔色差小于"}
                            MyTextInput{text_: "25"; width: 40; color: "white"}
                        }
                        Repeater{
                            model: ListModel{
                                ListElement{content: "辐射半径"; value: "1"; unit: "毫米"}
                                ListElement{content: "忽略四角的页码区域"; value: "10"; unit: "%宽或高"}
                            }
                            Row{
                                x: 20; spacing: 10
                                NativeText{text: model.content; width: 110}
                                MyTextInput{text_: model.value; width: 40; height: 20; color: "white"}
                                NativeText{text: model.unit}
                            }
                        }
                        MyCheckBox{text_: "生成对比图片"; x: 100}
                    }
                }
            }
            Rectangle{width: 1; height: root.height-menuBar.height; color: "lightGrey"}
            // column 2-2
            Column{
                width: root.width / 3
                y: 30
                spacing: 40
                ContentRect{
                    title: "去污点(处理全图区域)【 10 】"
                    Column{
                        y: 20
                        spacing: 10
                        MyCheckBox{text_: "去污点(正确率较低，有可能破坏内容)"; x: 15; height: 25}
                        Repeater{
                            model: ListModel{
                                ListElement{content: "污点阈值小于"; value: "160"; unit: "范围[0,254]"}
                                ListElement{content: "污点面积小于:"; value: "2.0"; unit: "平方毫米"}
                            }
                            Row{
                                x: 20; spacing: 10
                                NativeText{text: model.content; width: 80}
                                MyTextInput{text_: model.value; width: 50; color: "white"}
                                NativeText{text: model.unit}
                            }
                        }
                        MyCheckBox{text_: "生成对比图片"; x: 100}
                    }
                }
                ContentRect{
                    title: "去除红色印章【 11 】"
                    height: 170
                    Column{
                        y: 10
                        spacing: 12
                        x: 15
                        MyCheckBox{text_: "去除红色印章(只适合白纸黑字文件)"}
                        Row{
                            x: 5
                            NativeText{text: "去除类型"; width: 90}
                            MyComboBox{
                                model: ["印章","所有红色"]
                            }
                        }
                        Row{
                            spacing: 10
                            x: 5
                            NativeText{text: "印章大小:"; width: 80}
                            NativeText{text: "大于"}
                            MyTextInput{text_: "100"; width: 50; color: "white"}
                        }
                        Repeater{
                            model: ListModel{
                                ListElement{content: "擦除力度:"; value: 20; to: 60}
                                ListElement{content: "强化文字:"; value: 10; to: 30}
                            }
                            Row{
                                x: 5
                                spacing: 10
                                NativeText{text: content; width: 80}
                                MySlider{id: slider2_2_2; value: model.value; handle_width_: 10; handle_height_: 20; to: model.to}
                                NativeText{text: value}
                            }
                        }
                    }
                }
                ContentRect{
                    title: "加强红色印章【9】"
                    Column{
                        y: 10
                        x: 15
                        spacing: 15
                        MyCheckBox{text_: "加强红色印章(只适合白纸黑字文件)"; height: 20}
                        Row{
                            x: 5
                            NativeText{text: "加强类型"; width: 90}
                            MyComboBox{
                                model: ["印章","所有红色"]
                            }
                        }
                        Row{
                            spacing: 10
                            x: 5
                            NativeText{text: "印章大小:"; width: 80}
                            NativeText{text: "大于"}
                            MyTextInput{text_: "100"; width: 50; color: "white"}
                            NativeText{text: "平方毫米"}
                        }
                        Row{
                            x: 5
                            NativeText{text: "强化值"; width: 80}
                            MySlider{id: slider2_2_3; value: 30; handle_width_: 10; handle_height_: 20}
                            NativeText{text: slider2_2_3.value}
                        }
                    }
                }
            }
            Rectangle{width: 1; height: root.height-menuBar.height; color: "lightGrey"}
            // column 2-3
            Column{
                y: 25
                spacing: 40
                width: root.width / 3
                ContentRect{
                    title: "删除空白页【 12 】"
                    height: 140
                    Column{
                        y: 20
                        spacing: 6
                        MyCheckBox{x: 15; text_: "删除空白页"}
                        Row{
                            x: 12
                            Repeater{
                                model: ["按阈值","按文字"]
                                MyRadioButton{text_: modelData; width: 70}
                            }
                        }
                        Repeater{
                            model: ListModel{
                                ListElement{content: "内容面积小于"; value: "1.0"; operation: "%表示白页"}
                                ListElement{content: "阈值小于:"; value: "128"; operation: "表示内容"}
                            }
                            Row{
                                x: 40; spacing: 10
                                NativeText{text: model.content; width: 80}
                                MyTextInput{text_: model.value; width: 50; color: "white"}
                                NativeText{text: model.operation}
                            }
                        }
                    }
                }
                ContentRect{
                    title: "修改背景色【 13 】"
                    height: 140
                    Column{
                        y: 10; x: 15
                        spacing: 20
                        MyCheckBox{text_: "修改背景色(只适合白色背景图片)"; height: 20}
                        Row{
                            x: 5; spacing: 10
                            NativeText{text: "选择背景色: "}
                            Rectangle{
                                id: colorRect
                                width: 20; height: width;
                                color: "lightGreen"
                                MouseArea{anchors.fill: parent; onClicked: {colorDialog.open()}}
                            }
                            MyColorDialog{
                                id: colorDialog 
                                onAccepted: {
                                    colorRect.color = color
                                    rgb_textInput.text_ = red_ + "," + green_ + "," + blue_
                                }
                            }
                            Space{width: 15}
                            NativeText{text: "RGB"}
                            MyTextInput{id: rgb_textInput; text_: ""; width: 70; height: 20}
                        }
                        Row{
                            x: 5
                            spacing: 15
                            NativeText{text: "相片和插图: "}
                            MyComboBox{
                                width: 150
                                model: ["都换底色","仅相片不更换底色","相片、插图都不更换底色"]
                                currentIndex: 1
                            }
                        }
                    }
                }
                ContentRect{
                    title: "按文字方向旋正【 14 】"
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