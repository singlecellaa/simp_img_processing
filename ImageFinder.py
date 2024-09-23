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
        self.currentIndex = 0
        self.count = len(self._image_files)
        self._image_file = ""
        
    @Slot(str)
    def find_images(self,path):
        extensions = [str(ext, "utf-8") for ext in QImageReader.supportedImageFormats()]
        self._image_files = []
        for root, dirs, files in os.walk(path):
            for file in files:
                if file.lower().endswith(tuple(extensions)):
                    filePath = os.path.join(root,file)  
                    filePath = filePath.replace('\\', '/')
                    self._image_files.append(filePath)
        self.count = len(self._image_files)
        self.imagesFound.emit()
    @Property(list, notify=imagesFound)
    def image_files(self):
        return self._image_files
        
    @Slot(int)  
    def get_image(self,index):
        self.currentIndex = index
        self._image_file = "file:///" + self._image_files[index]
        self.imageGot.emit()
    @Property(str,notify=imageGot)
    def image_file(self):
        return self._image_file
    
    @Slot()
    def next_image(self):
        if self.currentIndex < self.count - 1:
            self.currentIndex += 1
            self._image_file = "file:///" + self._image_files[self.currentIndex]
            self.imageGot.emit()
    @Slot()
    def prev_image(self):
        if self.currentIndex > 0:
            self.currentIndex -= 1
            self._image_file = "file:///" + self._image_files[self.currentIndex]
            self.imageGot.emit()