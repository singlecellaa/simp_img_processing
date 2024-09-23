import os 
from PySide6.QtCore import Signal, QObject,Slot, Property
from PySide6.QtGui import QImageReader

import pymupdf

class ImageFinder(QObject):
    imagesFound = Signal() 
    imageGot = Signal()
    
    def __init__(self):
        super().__init__()
        self._image_files = []
        self.currentIndex: int = 0
        self.openPdf = False
        self._image_file = ""
        
    @Slot(str)
    def find_images(self,path):
        extensions = [str(ext, "utf-8") for ext in QImageReader.supportedImageFormats()]
        extensions.append("pdf")
        self._image_files = []
        for root, dirs, files in os.walk(path):
            for file in files:
                if file.lower().endswith(tuple(extensions)):
                    filePath = os.path.join(root,file)  
                    filePath = filePath.replace('\\', '/')
                    self._image_files.append(filePath)
        self.imagesFound.emit()
        self.currentIndex = 0
        self._image_file = "file:///" + self._image_files[0]
        self.imageGot.emit()
    @Property(list, notify=imagesFound)
    def image_files(self):
        return self._image_files
        
    @Slot(int)  
    def get_image(self,index):
        self.currentIndex = index
        filename = self._image_files[index]
        self._image_file = "file:///" + filename
        if filename[-3:] == "pdf":
            self.openPdf = True
            self._image_files = []
            pdf_document = pymupdf.open(filename)
            image_format = "png"
            dir_ = os.path.dirname(filename)
            file_ = os.path.basename(filename)
            os.makedirs(f"{dir_}/{file_[:-4]}",exist_ok=True)
            for page_num in range(pdf_document.page_count):
                page = pdf_document.load_page(page_num)
                pix = page.get_pixmap()
                output_image_path = f"{filename[:-4]}/{file_[:-4]}_image{page_num+1:02d}.{image_format}"
                pix.save(output_image_path)
                self._image_files.append(output_image_path)
            self.imagesFound.emit()
            self.currentIndex = 0
            self._image_file = "file:///" + self._image_files[0]
        self.imageGot.emit()
    @Property(str,notify=imageGot)
    def image_file(self):
        return self._image_file
    
    @Slot()
    def next_image(self):
        if self.currentIndex < len(self._image_files) - 1:
            self.currentIndex += 1
            self._image_file = "file:///" + self._image_files[self.currentIndex]
            self.imageGot.emit()
        else:
            if self.openPdf:
                self.openPdf = False
                self.goUpperLevelDir(self._image_file)
    @Slot()
    def prev_image(self):
        if self.currentIndex > 0:
            self.currentIndex -= 1
            self._image_file = "file:///" + self._image_files[self.currentIndex]
            self.imageGot.emit()
        else:
            if self.openPdf:
                    self.openPdf = False
                    self.goUpperLevelDir(self._image_file)
    
    def goUpperLevelDir(self,filename):
        cur_dir = os.path.dirname(filename)
        upper_level_dir = os.path.dirname(cur_dir)[8:]
        self.find_images(upper_level_dir)