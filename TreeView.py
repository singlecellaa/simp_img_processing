from PySide6.QtQuickWidgets import QQuickWidget
from PySide6.QtWidgets import QTreeView, QFileSystemModel, QVBoxLayout
from PySide6.QtCore import Signal, QDir, Property, Slot

class TreeViewWidget(QQuickWidget):
    # directoryChanged = Signal(str)
    
    def __init__(self,parent=None):
        print("treeView widget init")
        super(TreeViewWidget,self).__init__(parent)
        self.tree_view = QTreeView(self)
        
        self._directory_path = QDir.currentPath()
        self.directory_path = self._directory_path
        
        self.model = QFileSystemModel()
        self.model.setRootPath(self._directory_path)
        
        # self.tree_view.setModel(self.model)
        # self.tree_view.setRootIndex(self.model.index(self._directory_path))
        
        # layout = QVBoxLayout(self) 
        # layout.addWidget(self.tree_view)
        # self.setLayout(layout)
    @Slot(result=str)
    def get_directory_path(self):
        return self._directory_path
    # def set_directory_path(self, path):
    #     if self._directory_path != path:
    #         self._directory_path = path
    #         self.tree_view.setRootIndex(self.model.index(path))
    #         self.directoryChanged.emit(path)
    # directory_path = Property(str, get_directory_path, set_directory_path, notify=directoryChanged)