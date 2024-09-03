from PySide6.QtGui import QGuiApplication
from PySide6.QtQml import QQmlApplicationEngine
import sys
from pathlib import Path


from PySide6.QtWidgets import QFileSystemModel, QSplitter, QTreeView,QWidget
from PySide6.QtCore import QDir

from pprint import pprint



if __name__ == "__main__":
    app = QGuiApplication(sys.argv)
    
    model = QFileSystemModel()
    model.setRootPath(QDir.currentPath())
    splitter = QSplitter()
    tree = QTreeView(splitter)
    tree.setModel(model)
    tree.setRootIndex()
    
    container = QWidget.createWindowContainer(splitter)
    
    engine = QQmlApplicationEngine()
    
    engine.rootContext().setContextProperty("fileSystemModel",model)
    engine.rootContext().setContextProperty(model.index(QDir.currentPath()))
    
    
    engine.load(Path(__file__).parent / "qml/window/Main.qml")
    
    # engine.load(Path(__file__).parent / "Test.qml")
    
    if not engine.rootObjects():
        sys.exit(-1)
    exit_code = app.exec()
    del engine
    sys.exit(exit_code)