from PySide6.QtGui import QGuiApplication
from PySide6.QtQml import QQmlApplicationEngine
import sys
from pathlib import Path


from PySide6.QtWidgets import QFileSystemModel
from PySide6.QtCore import QDir


if __name__ == "__main__":
    app = QGuiApplication(sys.argv)
    fileSystemModel = QFileSystemModel()
    # fileSystemModel.setRootPath(QDir.rootPath())
    fileSystemModel.setRootPath("E:/qt_project/pyside/image_processor")
    
    engine = QQmlApplicationEngine()
    engine.rootContext().setContextProperty("fileSystemModel",fileSystemModel)
    engine.load(Path(__file__).parent / "qml/window/Main.qml")
    
    # engine.load(Path(__file__).parent / "Test.qml")
    
    if not engine.rootObjects():
        sys.exit(-1)
    exit_code = app.exec()
    del engine
    sys.exit(exit_code)