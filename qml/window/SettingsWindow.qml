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
                    text_color__: "#23c423"
                    font_weight__: Font.DemiBold
                    pointSize__: 11
                    hori_padding_: 20
                    border_color_: "#b5792b"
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