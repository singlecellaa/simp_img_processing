import os 
from PySide6.QtCore import Signal, QObject,Slot, Property
from PySide6.QtGui import QImageReader

from pprint import pprint

class ImageFinder(QObject):
    imagesFound = Signal() 
    
    def __init__(self):
        super().__init__()
        self._image_files = []
        
    @Property(list, notify=imagesFound)
    def image_files(self):
        return self._image_files
    
    @Slot(str)
    def find_images(self,path):
        extensions = [str(ext, "utf-8") for ext in QImageReader.supportedImageFormats()]
        self._image_files = []
        for root, dirs, files in os.walk(path):
            for file in files:
                if file.lower().endswith(tuple(extensions)):
                    self._image_files.append(os.path.join(root,file))
        self.imagesFound.emit()
        
