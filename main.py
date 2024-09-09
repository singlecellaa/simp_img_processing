from PySide6.QtQml import QQmlApplicationEngine
import sys
from pathlib import Path

from PySide6.QtWidgets import QFileSystemModel, QApplication
from PySide6.QtCore import QDir

from pprint import pprint

from FileSystemModel import FileSystemModel

# from PySide6.QtQuickControls2 import QQuickStyle

if __name__ == "__main__":
    app = QApplication(sys.argv)
    # QQuickStyle.setStyle("Universal")
    
    fileSystemModel = FileSystemModel()
    # fileSystemModel.print_model_structure()
    
    engine = QQmlApplicationEngine()
    
    engine.rootContext().setContextProperty("fileSystemModel",fileSystemModel)
    # engine.addImportPath(':/qt-project.org/imports/QtQuick/Dialogs/quickimpl/+Universal')

    engine.load(Path(__file__).parent / "qml/window/Main.qml")
    # pprint(engine.importPathList())
    
    # engine.load(Path(__file__).parent / "Test.qml")
    
    if not engine.rootObjects():
        sys.exit(-1)
    exit_code = app.exec()
    del engine
    sys.exit(exit_code)