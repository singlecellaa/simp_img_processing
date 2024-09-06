from PySide6.QtCore import QModelIndex,Qt
from PySide6.QtWidgets import QFileSystemModel
from PySide6.QtCore import QDir, Slot

class FileSystemModel(QFileSystemModel):
    def __init__(self,parent=None):
        super().__init__(parent)
        self.root_index = self.setRootPath(QDir.currentPath())
        self.setFilter(QDir.AllEntries | QDir.NoDotAndDotDot)
        self.setNameFilters(["*.png","*.jpg","*.jpeg","*.bmp","*.gif"])
        # self.setNameFilterDisables(False) 
        
    def roleNames(self):
        roles = {
            Qt.UserRole + 1: b"fileName",
            Qt.UserRole + 2: b"fileSize",
            Qt.UserRole + 3: b"fileType",
            Qt.UserRole + 4: b"lastModified",
            Qt.UserRole + 5: b"depth",
            Qt.UserRole + 6: b"isDir",
            Qt.UserRole + 7: b"rootPath"
        }
        return roles
    def data(self, index, role=Qt.DisplayRole):
        if not index.isValid():
            return None
        if role == Qt.UserRole + 1:
            return self.fileName(index)
        elif role == Qt.UserRole + 2:
            return self.size(index)
        elif role == Qt.UserRole + 3:
            return self.type(index)
        elif role == Qt.UserRole + 4:
            return self.lastModified(index)
        elif role == Qt.UserRole + 5:
            return self.get_depth(index)
        elif role == Qt.UserRole + 6:
            return self.isDir(index)
        elif role == Qt.UserRole + 7:
            return self.rootPath()
        return super().data(index,role)
    
    def get_depth(self, index):
        depth = 0
        while index.isValid():
            index = index.parent()
            depth += 1
        return depth - 1
    # def filterAcceptsRow(self,row,parent):
    #     index = self.index(row, 0, parent)
    #     if self.isDir(index):
    #         return True
    #     return super().filterAcceptsRow(row,parent)
    @Slot()
    def getRootPath(self):
        return self.filePath(self.root_index)
    
    def print_model_structure(self, parent=QModelIndex(),indent=0):
        row_count = self.rowCount(parent)
        col_count = self.columnCount(parent)
        for row in range(row_count):
            index = self.index(row,0,parent)
            print("current index: ", index)
            data = [self.data(self.index(row,col,parent),role=Qt.DisplayRole) for col in range(col_count)]
            print(" " * indent + str(data))
            
            if self.hasChildren(index):
                self.print_model_structure(index,indent+4)