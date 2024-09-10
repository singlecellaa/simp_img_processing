import sys
from pathlib import Path
from PySide6.QtQml import QQmlApplicationEngine
from PySide6.QtWidgets import QApplication

from FileSystemModel import FileSystemModel
from ImageFinder import ImageFinder

if __name__ == "__main__":
    app = QApplication(sys.argv)

    fileSystemModel = FileSystemModel()
    # fileSystemModel.print_model_structure()
    
    imageFinder = ImageFinder()
    
    engine = QQmlApplicationEngine()
    engine.rootContext().setContextProperty("fileSystemModel",fileSystemModel)
    engine.rootContext().setContextProperty("imageFinder", imageFinder)
    engine.load(Path(__file__).parent / "qml/window/Main.qml")
    
    # engine.load(Path(__file__).parent / "Test.qml")
    
    if not engine.rootObjects():
        sys.exit(-1)
    exit_code = app.exec()
    del engine
    sys.exit(exit_code)