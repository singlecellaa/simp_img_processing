TreeView {
    id: treeView
    width: parent.width + 20; height: parent.height
    x: 10; y: 10
    model: fileSystemModel
    property int currentIndex: -1

    delegate: Row{
        width: treeView.width; height: 30
        spacing: 5
        Rectangle{
            width: 8; height: width; radius: 2; y: 4
            color: "lightBlue"
            // border{width: 1; color: model.isDir ? "grey" : "transparent"}
            // Icon{
            //     visible: model.isDir
            //     icon_: treeView.isExpanded(model) ? "minus_icon.png" : "plus_icon.png"
            //     imagePath: root.imagePath
            //     anchors.centerIn: parent
            //     width: parent.width - 2
            // }
            MouseArea{
                anchors.fill: parent; 
                onClicked: {
                    treeView.toggleExpanded(model)
                    console.log(treeView.isExpanded(model) ? "collapse" : "expand")
                }
            }
        }
        Rectangle{
            width: 50; height: filename_text.height
            Row{
                spacing: 10
                // Icon{icon_: model.isDir ? "file_icon.png" : "image_icon.png"; imagePath: root.imagePath; width: 15}
                Rectangle{
                    width: filename_text.width; height: filename_text.height
                    NativeText{id: filename_text; text: model.fileName; color: treeView.currentIndex === index ? "white" : "black"}
                    color: treeView.currentIndex === index ? "#3882f2" : "white"
                }
            }
            MouseArea{anchors.fill: parent; onClicked: treeView.currentIndex = index}
        }
        Component.onCompleted: {
            console.log("filePath" + model.filePath)
            console.log("fileName" + model.fileName)
        }
    }
}