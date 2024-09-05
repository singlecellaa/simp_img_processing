from PySide6.QtQml import QQmlApplicationEngine
import sys
from pathlib import Path

from PySide6.QtWidgets import QFileSystemModel, QApplication
from PySide6.QtCore import QDir

from pprint import pprint

from FileSystemModel import print_model_structure
from GreenRectangle import GreenRectangle
from TreeView import TreeViewWidget

from PySide6.QtQml import qmlRegisterType

if __name__ == "__main__":
    app = QApplication(sys.argv)
    
    qmlRegisterType(GreenRectangle,"CustomComponents", 1, 0, "GreenRectangle")
    qmlRegisterType(TreeViewWidget,"CustomComponents", 1, 0, "TreeViewWidget")
    
    fileSystemModel = QFileSystemModel()
    # fileSystemModel.setRootPath(QDir.currentPath())
    # print_model_structure(fileSystemModel)
    
    engine = QQmlApplicationEngine()
    
    # engine.rootContext().setContextProperty("fileSystemModel",fileSystemModel)
    
    engine.load(Path(__file__).parent / "qml/window/Main.qml")
    
    # engine.load(Path(__file__).parent / "Test.qml")
    
    if not engine.rootObjects():
        sys.exit(-1)
    exit_code = app.exec()
    del engine
    sys.exit(exit_code)