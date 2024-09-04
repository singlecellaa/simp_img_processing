from PySide6.QtCore import QModelIndex,Qt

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
        
        # print(f"File Name: {file_name}")
        # print(f"File Size: {file_size}")
        # print(f"File Type: {file_type}")
        # print(f"Last Modified: {last_modified}")
        
        if model.hasChildren(index):
            print_model_structure(model,index,indent+4)