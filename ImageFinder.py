import os 
from PySide6.QtCore import Signal, QObject,Slot, Property
from PySide6.QtGui import QImageReader

from pprint import pprint

class ImageFinder(QObject):
    imagesFound = Signal() 
    imageGot = Signal()
    
    def __init__(self):
        super().__init__()
        self._image_files = []
        self._image_file = ""
        
    @Slot(str)
    def find_images(self,path):
        extensions = [str(ext, "utf-8") for ext in QImageReader.supportedImageFormats()]
        self._image_files = []
        for root, dirs, files in os.walk(path):
            for file in files:
                if file.lower().endswith(tuple(extensions)):
                    self._image_files.append(os.path.join(root,file))
        self.imagesFound.emit()
    @Property(list, notify=imagesFound)
    def image_files(self):
        return self._image_files
        
    @Slot(str)  
    def get_image(self,path):
        path = path.replace('\\', '/')
        self._image_file = "file:///" + path
        self.imageGot.emit()
    @Property(str,notify=imageGot)
    def image_file(self):
        return self._image_file
        
