from PySide6.QtQuick import QQuickPaintedItem
from PySide6.QtGui import QPainter, QColor
from PySide6.QtCore import QRectF

class GreenRectangle(QQuickPaintedItem):
    def __init__(self,parent=None):
        super().__init__(parent)
        self.setWidth(50)
        self.setHeight(50)
    def paint(self,painter: QPainter):
        rect = QRectF(0,0,self.width(),self.height())
        painter.setBrush(QColor("green"))
        painter.drawRect(rect)