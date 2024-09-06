from PySide6.QtCore import QModelIndex,Qt
from PySide6.QtWidgets import QFileSystemModel
from PySide6.QtCore import QDir, Slot

class FileSystemModel(QFileSystemModel):
    def __init__(self,parent=None):
        super().__init__(parent)
        self.root_index = self.setRootPath(QDir.currentPath())
        # self.root_index = self.index(QDir.currentPath())
        print(self.filePath(self.root_index))
        # self.root_index = self.index("E:/qt_project/pyside/image_processor")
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
    @Slot()
    def getRootPath(self):
        # return self.filePath(self.root_index)
        return "getRootPath return"
    
def print_model_structure(model, parent=QModelIndex(),indent=0):
    row_count = model.rowCount(parent)
    col_count = model.columnCount(parent)
    
    for row in range(row_count):
        index = model.index(row,0,parent)
        data = [model.data(model.index(row,col,parent),role=Qt.DisplayRole) for col in range(col_count)]
        print(" " * indent + str(data))
        
        file_name     = model.data(index,role=Qt.DisplayRole)
        file_size     = model.data(model.index(row,1,parent),role=Qt.DisplayRole)
        file_type     = model.data(model.index(row,2,parent),role=Qt.DisplayRole)
        last_modified = model.data(model.index(row,3,parent),role=Qt.DisplayRole)
        
        if model.hasChildren(index):
            print_model_structure(model,index,indent+4)