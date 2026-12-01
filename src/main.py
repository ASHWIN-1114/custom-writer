import sys
import os
import uuid
import math
from PySide6.QtWidgets import (QApplication, QGraphicsItem, QMainWindow, QStyle, QWidget, QVBoxLayout,
                               QHBoxLayout, QLabel, QLineEdit, QDoubleSpinBox,
                               QSpinBox, QPushButton, QSplitter, QScrollArea,
                               QGraphicsView, QGraphicsScene, QGraphicsPathItem,
                               QFormLayout, QGroupBox, QTextEdit, QFileDialog,
                               QMessageBox, QGraphicsItemGroup, QGraphicsRectItem,
                               QButtonGroup, QListWidget, QAbstractItemView, QSlider, QGraphicsEllipseItem)
from PySide6.QtGui import QPainterPath, QPen, QColor, QBrush, QPainter, QIcon, QResizeEvent
from PySide6.QtCore import Qt, QTimer
from fanuc_writer import FanucProgramGenerator

# In the .exe, PyInstaller unpacks bundled files to sys._MEIPASS; from source, assets/ is next to src/
BASE_DIR = getattr(sys, "_MEIPASS", os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
ICON_PATH = os.path.join(BASE_DIR, "assets", "pen_icon.png")


class NoScrollDoubleSpinBox(QDoubleSpinBox):
    """Spin box that ignores the mouse wheel, so scrolling the sidebar never changes values."""
    def wheelEvent(self, event):
        event.ignore()


class NoScrollSpinBox(QSpinBox):
    def wheelEvent(self, event):
        event.ignore()


class TextModel:
    """One text block on the sheet and its layout settings (mm)."""
    def __init__(self, name, text):
        self.name = name
        self.text = text
        self.start_x = 20.0
        self.start_y = 180.0
        self.letter_w = 12.0
        self.letter_h = 20.0
        self.space_char = 4.0
        self.space_line = 12.0
        self.align = 'left'


class DraggableSketchItem(QGraphicsItemGroup):
    """Canvas group (a text block or a sketch shape) that can be dragged to move it."""
    def __init__(self, shape_id, update_callback):
        super().__init__()
        self.shape_id = shape_id
        self.update_callback = update_callback
        self.setFlag(QGraphicsItem.GraphicsItemFlag.ItemIsMovable, True)
        self.setFlag(QGraphicsItem.GraphicsItemFlag.ItemIsSelectable, True)
        self.setCursor(Qt.CursorShape.OpenHandCursor)

    def mousePressEvent(self, event):
        self.setCursor(Qt.CursorShape.ClosedHandCursor)
        super().mousePressEvent(event)

    def mouseReleaseEvent(self, event):
        self.setCursor(Qt.CursorShape.OpenHandCursor)
        super().mouseReleaseEvent(event)
        dx = self.pos().x()
        dy = self.pos().y()
        if dx != 0 or dy != 0:
            self.update_callback(self.shape_id, dx, dy)
            self.setPos(0, 0)


class InteractiveScene(QGraphicsScene):
    """Canvas that handles the sketch tools: select, pen, line, arc, circle and eraser."""
    def __init__(self, app_ref, parent=None):
        super().__init__(parent)
        self.app = app_ref
        self.is_drawing = False
        self.arc_step = 0
        self.current_tool_data = None
        self.temp_path_item = None
        self.temp_indicator_item = None

        self.snap_marker = QGraphicsEllipseItem(-4, -4, 8, 8)
        self.snap_marker.setPen(QPen(QColor("#ffcc00"), 2))
        self.snap_marker.setBrush(QBrush(QColor(255, 204, 0, 100)))
        self.snap_marker.setZValue(1000)
        self.snap_marker.hide()
        self.addItem(self.snap_marker)

        self.pen = QPen(QColor("#ffcc00"))
        self.pen.setWidthF(2.0)
        self.pen.setJoinStyle(Qt.PenJoinStyle.RoundJoin)
        self.pen.setCapStyle(Qt.PenCapStyle.RoundCap)
        self.indicator_pen = QPen(QColor(255, 255, 255, 150))
        self.indicator_pen.setWidthF(1.0)
        self.indicator_pen.setStyle(Qt.PenStyle.DashLine)

    def get_snapped_pos(self, scene_pos):
        """Converts a scene position to paper mm (Y up) and snaps to nearby shape endpoints."""
        ph = self.app.in_paper_h.value()
        raw_x, raw_y = scene_pos.x(), ph - scene_pos.y()
        best_dist = float('inf')
        best_pt = (raw_x, raw_y)
        pts = []
        for d in self.app.drawings:
            if d.get('type') == 'line': pts.extend([d['p1'], d['p2']])
            elif d.get('type') == 'circle': pts.append(d['center'])
            elif d.get('type') == 'arc': pts.extend([d['p1'], d['p2'], d['pmid']])
            elif d.get('type') == 'freehand' and d.get('points'): pts.extend([d['points'][0], d['points'][-1]])

        for p in pts:
            dist = math.hypot(p[0] - raw_x, p[1] - raw_y)
            if dist < 6.0 and dist < best_dist:
                best_dist = dist
                best_pt = p

        if best_dist < 6.0:
            self.snap_marker.setPos(best_pt[0], ph - best_pt[1])
            self.snap_marker.show()
        else:
            self.snap_marker.hide()

        return best_pt[0], best_pt[1]

    def _get_arc_points(self, p1, pmid, p2):
        """Returns points along the circular arc from p1 through pmid to p2."""
        temp = p2[0] * p2[0] + p2[1] * p2[1]
        bc = (p1[0] * p1[0] + p1[1] * p1[1] - temp) / 2
        cd = (temp - pmid[0] * pmid[0] - pmid[1] * pmid[1]) / 2
        det = (p1[0] - p2[0]) * (p2[1] - pmid[1]) - (p2[0] - pmid[0]) * (p1[1] - p2[1])

        if abs(det) < 1e-6:
            return [p2]

        cx = (bc * (p2[1] - pmid[1]) - cd * (p1[1] - p2[1])) / det
        cy = ((p1[0] - p2[0]) * cd - (p2[0] - pmid[0]) * bc) / det
        r = math.hypot(p1[0] - cx, p1[1] - cy)

        cp = (pmid[0] - p1[0]) * (p2[1] - pmid[1]) - (pmid[1] - p1[1]) * (p2[0] - pmid[0])
        a1 = math.atan2(p1[1] - cy, p1[0] - cx)
        a2 = math.atan2(p2[1] - cy, p2[0] - cx)

        if cp > 0:
            if a2 < a1: a2 += 2 * math.pi
        else:
            if a2 > a1: a2 -= 2 * math.pi

        steps = 20
        pts = []
        for i in range(1, steps + 1):
            t = i / steps
            ang = a1 + (a2 - a1) * t
            pts.append((cx + r * math.cos(ang), cy + r * math.sin(ang)))
        return pts

    def _get_discretized_arc(self, p1, pmid, p2, ph):
        path = QPainterPath()
        path.moveTo(p1[0], ph - p1[1])
        vp1, vpm, vp2 = (p1[0], ph - p1[1]), (pmid[0], ph - pmid[1]), (p2[0], ph - p2[1])
        pts = self._get_arc_points(vp1, vpm, vp2)
        for pt in pts: path.lineTo(pt[0], pt[1])
        return path

    def mousePressEvent(self, event):
        mode = self.app.current_tool

        if mode == 'select' and event.button() == Qt.MouseButton.LeftButton:
            self.select_at(event.scenePos())
            super().mousePressEvent(event)
            return

        if mode in ('pen', 'line', 'circle', 'arc') and event.button() == Qt.MouseButton.LeftButton:
            rx, ry = self.get_snapped_pos(event.scenePos())

            if mode == 'arc':
                # Arc: click 1 = start, release = end, click 2 = point the arc passes through
                if self.arc_step == 0:
                    self.arc_step = 1
                    self.current_tool_data = {'p1': (rx, ry), 'p2': (rx, ry), 'pmid': None}
                    self.is_drawing = True
                    self.temp_path_item = QGraphicsPathItem()
                    self.temp_path_item.setPen(self.pen)
                    self.addItem(self.temp_path_item)
                elif self.arc_step == 2:
                    self.current_tool_data['pmid'] = (rx, ry)
                    self.app.drawings.append({'type': 'arc', 'id': str(uuid.uuid4()), 'p1': self.current_tool_data['p1'], 'p2': self.current_tool_data['p2'], 'pmid': self.current_tool_data['pmid'], 'selected': True})
                    self.arc_step = 0
                    self.is_drawing = False
                    self._cleanup_temp_items()
                    self.app.update_preview()
                return

            self.is_drawing = True
            self.temp_path_item = QGraphicsPathItem()
            self.temp_path_item.setPen(self.pen)
            self.addItem(self.temp_path_item)

            if mode == 'pen': self.current_tool_data = [(rx, ry)]
            elif mode == 'line': self.current_tool_data = {'p1': (rx, ry), 'p2': (rx, ry)}
            elif mode == 'circle': self.current_tool_data = {'center': (rx, ry), 'radius': 0}
            return

        if mode == 'eraser' and event.button() == Qt.MouseButton.LeftButton:
            self.erase_at(event.scenePos())
            return

        super().mousePressEvent(event)

    def mouseMoveEvent(self, event):
        mode = self.app.current_tool
        rx, ry = self.get_snapped_pos(event.scenePos())
        ph = self.app.in_paper_h.value()

        if mode == 'line' and self.is_drawing:
            p1 = self.current_tool_data['p1']
            l = math.hypot(rx - p1[0], ry - p1[1])
            self.app.lbl_status.setText(f"Length: {l:.1f} mm")
        elif mode == 'circle' and self.is_drawing:
            c = self.current_tool_data['center']
            r = math.hypot(rx - c[0], ry - c[1])
            self.app.lbl_status.setText(f"Radius: {r:.1f} mm")
        else:
            self.app.lbl_status.setText(f"X: {rx:.1f}  Y: {ry:.1f}")

        if self.is_drawing and mode in ('pen', 'line', 'circle', 'arc'):
            path = QPainterPath()
            self._cleanup_indicator()

            if mode == 'pen':
                self.current_tool_data.append((rx, ry))
                first = True
                for cx, cy in self.current_tool_data:
                    if first: path.moveTo(cx, ph - cy); first = False
                    else: path.lineTo(cx, ph - cy)

            elif mode == 'line':
                self.current_tool_data['p2'] = (rx, ry)
                p1 = self.current_tool_data['p1']
                path.moveTo(p1[0], ph - p1[1])
                path.lineTo(rx, ph - ry)

            elif mode == 'circle':
                c = self.current_tool_data['center']
                r = math.hypot(rx - c[0], ry - c[1])
                self.current_tool_data['radius'] = r
                path.addEllipse(c[0] - r, (ph - c[1]) - r, r * 2, r * 2)
                self.temp_indicator_item = QGraphicsPathItem()
                ipath = QPainterPath()
                ipath.moveTo(c[0], ph - c[1])
                ipath.lineTo(rx, ph - ry)
                self.temp_indicator_item.setPath(ipath)
                self.temp_indicator_item.setPen(self.indicator_pen)
                self.addItem(self.temp_indicator_item)

            elif mode == 'arc':
                if self.arc_step == 1:
                    self.current_tool_data['p2'] = (rx, ry)
                    p1 = self.current_tool_data['p1']
                    path.moveTo(p1[0], ph - p1[1])
                    path.lineTo(rx, ph - ry)
                elif self.arc_step == 2:
                    p1 = self.current_tool_data['p1']
                    p2 = self.current_tool_data['p2']
                    path = self._get_discretized_arc(p1, (rx, ry), p2, ph)

            if self.temp_path_item:
                self.temp_path_item.setPath(path)
            return

        if mode == 'eraser' and event.buttons() & Qt.MouseButton.LeftButton:
            self.erase_at(event.scenePos())
            return

        super().mouseMoveEvent(event)

    def mouseReleaseEvent(self, event):
        mode = self.app.current_tool
        if mode == 'arc' and self.arc_step == 1:
            rx, ry = self.get_snapped_pos(event.scenePos())
            self.current_tool_data['p2'] = (rx, ry)
            self.arc_step = 2
            return

        if self.is_drawing and mode in ('pen', 'line', 'circle') and event.button() == Qt.MouseButton.LeftButton:
            self.is_drawing = False
            s_id = str(uuid.uuid4())
            if mode == 'pen' and len(self.current_tool_data) > 1:
                self.app.drawings.append({'type': 'freehand', 'id': s_id, 'points': self.current_tool_data, 'epsilon': 1.0, 'selected': True})
            elif mode == 'line':
                self.app.drawings.append({'type': 'line', 'id': s_id, 'p1': self.current_tool_data['p1'], 'p2': self.current_tool_data['p2'], 'selected': True})
            elif mode == 'circle' and self.current_tool_data['radius'] > 1:
                self.app.drawings.append({'type': 'circle', 'id': s_id, 'center': self.current_tool_data['center'], 'radius': self.current_tool_data['radius'], 'selected': True})

            self._cleanup_temp_items()
            self.app.select_stroke(s_id)
            return

        if mode == 'eraser' and event.button() == Qt.MouseButton.LeftButton:
            self.app.update_preview()
            return

        super().mouseReleaseEvent(event)

    def _cleanup_indicator(self):
        if self.temp_indicator_item:
            self.removeItem(self.temp_indicator_item)
            self.temp_indicator_item = None

    def _cleanup_temp_items(self):
        if self.temp_path_item:
            self.removeItem(self.temp_path_item)
            self.temp_path_item = None
        self._cleanup_indicator()

    def erase_at(self, pos):
        for item in self.items(pos):
            s_id = item.data(0)
            if s_id:
                self.app.drawings = [d for d in self.app.drawings if d.get('id') != s_id and d.get('msg_idx') != s_id]
                self.removeItem(item)
                return

    def select_at(self, pos):
        found = False
        for item in self.items(pos):
            s_id = item.data(0)
            if s_id is not None:
                if self.app.current_selection_id != s_id:
                    self.app.select_stroke(s_id)
                found = True
                break
        if not found:
            if self.app.current_selection_id is not None:
                self.app.select_stroke(None)


class FanucWriterApp(QMainWindow):
    def __init__(self):
        super().__init__()
        self.setWindowTitle("Custom Writer")
        self.resize(1600, 950)
        self.setWindowIcon(QIcon(ICON_PATH))

        self.setStyleSheet("""
            QMainWindow, QWidget, QSplitter { background-color: #0f0f0f; color: #eeeeee; font-family: 'Segoe UI', sans-serif; }
            QGroupBox { border: 1px solid #ffcc00; border-radius: 5px; margin-top: 15px; padding-top: 15px; font-weight: bold; }
            QGroupBox::title { subcontrol-origin: margin; subcontrol-position: top center; padding: 0 5px; color: #ffcc00; }
            QScrollArea { border: none; }
            
            QPushButton { 
                background-color: #1e1e1e; color: #ffcc00; border: 1px solid #ffcc00; 
                border-radius: 4px; padding: 6px; font-weight: bold; 
            }
            QPushButton:hover { background-color: #ffcc00; color: #0f0f0f; }
            QPushButton:checked { background-color: #ff3333; color: white; border: 1px solid #ff3333; }
            
            QTextEdit, QListWidget, QLineEdit { 
                background-color: #1a1a1a; color: white; border: 1px solid #333; padding: 4px; border-radius: 3px;
            }
            QSpinBox, QDoubleSpinBox {
                background-color: #1a1a1a; color: white; border: 1px solid #333; padding: 4px; border-radius: 3px;
                min-height: 24px;
            }
            QTextEdit:focus, QListWidget:focus, QSpinBox:focus, QDoubleSpinBox:focus { border: 1px solid #ffcc00; }
            QLabel { color: #cccccc; }
        """)

        self.messages = [TextModel("Message 1", "ENTER YOUR \nTEXT")]
        self.drawings = []
        self.current_tool = 'select'
        self.current_selection_id = None
        self.blue_mode = False
        self._is_updating_ui = False

        self._build_ui()
        self.msg_list.setCurrentRow(0)
        self.select_stroke("msg_0")
        self.update_preview()

    def resizeEvent(self, event: QResizeEvent):
        super().resizeEvent(event)
        self.fit_canvas()

    def fit_canvas(self):
        if hasattr(self, 'scene') and hasattr(self, 'view'):
            margin = 40
            w, h = self.in_paper_w.value(), self.in_paper_h.value()
            self.scene.setSceneRect(-margin, -margin, w + margin * 2, h + margin * 2)
            QTimer.singleShot(0, lambda: self.view.fitInView(self.scene.sceneRect(), Qt.AspectRatioMode.KeepAspectRatio))

    def _build_ui(self):
        main_widget = QWidget()
        self.setCentralWidget(main_widget)
        main_layout = QHBoxLayout(main_widget)
        main_layout.setContentsMargins(0, 0, 0, 0)

        splitter = QSplitter(Qt.Orientation.Horizontal)
        main_layout.addWidget(splitter)

        left_container = QWidget()
        left_container_layout = QVBoxLayout(left_container)
        left_container_layout.setContentsMargins(0, 0, 0, 0)

        left_panel = QWidget()
        left_layout = QVBoxLayout(left_panel)
        left_layout.setContentsMargins(15, 15, 15, 15)

        self._build_sidebar(left_layout)

        scroll_area = QScrollArea()
        scroll_area.setWidgetResizable(True)
        scroll_area.setHorizontalScrollBarPolicy(Qt.ScrollBarPolicy.ScrollBarAlwaysOff)
        scroll_area.setMinimumWidth(450)
        scroll_area.setWidget(left_panel)
        left_container_layout.addWidget(scroll_area)

        self.btn_save = QPushButton("GENERATE && SAVE PROGRAM")
        self.btn_save.setMinimumHeight(60)
        self.btn_save.setStyleSheet("background-color: #ffcc00; color: #0f0f0f; font-size: 16px; margin: 10px; border: none;")
        self.btn_save.clicked.connect(self.save_file)
        left_container_layout.addWidget(self.btn_save)
        splitter.addWidget(left_container)

        right_container = QWidget()
        right_layout = QHBoxLayout(right_container)
        right_layout.setContentsMargins(0, 0, 0, 0)
        right_layout.setSpacing(0)

        self._build_vertical_toolbar(right_layout)

        canvas_container = QWidget()
        canvas_layout = QVBoxLayout(canvas_container)
        canvas_layout.setContentsMargins(0, 0, 0, 0)
        canvas_layout.setSpacing(0)

        self.scene = InteractiveScene(self)
        self.view = QGraphicsView(self.scene)
        self.view.setRenderHint(QPainter.RenderHint.Antialiasing)
        self.view.setStyleSheet("background-color: #151515; border: none;")
        canvas_layout.addWidget(self.view)

        self.lbl_status = QLabel("Idle")
        self.lbl_status.setStyleSheet("background-color: #ffcc00; color: #0f0f0f; font-weight: bold; padding: 4px;")
        canvas_layout.addWidget(self.lbl_status)

        right_layout.addWidget(canvas_container)
        splitter.addWidget(right_container)
        splitter.setSizes([450, 1150])

    def _build_vertical_toolbar(self, layout):
        self.toolbar_widget = QWidget()
        self.toolbar_widget.setFixedWidth(65)
        self.toolbar_widget.setStyleSheet("background-color: #1e1e1e; border-right: 1px solid #333;")

        t_layout = QVBoxLayout(self.toolbar_widget)
        t_layout.setContentsMargins(5, 15, 5, 15)
        t_layout.setSpacing(10)

        self.tool_group = QButtonGroup(self)
        tools = [
            ('select', "⛶\nSelect"),
            ('pen', "✎\nPen"),
            ('line', "📏\nLine"),
            ('arc', "⌒\nArc"),
            ('circle', "⭕\nCircle"),
            ('eraser', "✖\nErase"),
        ]

        for idx, (t_id, label) in enumerate(tools):
            btn = QPushButton(label)
            btn.setCheckable(True)
            btn.setFixedSize(55, 55)
            btn.setStyleSheet("""
                QPushButton { font-size: 11px; }
                QPushButton:checked { background-color: #ffcc00; color: #0f0f0f; border: none; }
            """)
            self.tool_group.addButton(btn, id=idx)
            t_layout.addWidget(btn)
            btn.setProperty("tool_name", t_id)

        self.tool_group.button(0).setChecked(True)
        self.tool_group.idClicked.connect(self.on_tool_changed)

        t_layout.addSpacing(20)

        btn_undo = QPushButton("↩\nUndo")
        btn_undo.setFixedSize(55, 55)
        btn_undo.setStyleSheet("QPushButton { border-color: #ff3333; color: #ff3333; } QPushButton:hover { background-color: #ff3333; color: white; }")
        btn_undo.clicked.connect(self.undo_sketch)
        t_layout.addWidget(btn_undo)

        self.btn_blue = QPushButton("🔵\nBlue")
        self.btn_blue.setCheckable(True)
        self.btn_blue.setFixedSize(55, 55)
        self.btn_blue.setStyleSheet("QPushButton { border-color: #00aaff; color: #00aaff; } QPushButton:checked { background-color: #00aaff; color: #0f0f0f; border: none; }")
        self.btn_blue.clicked.connect(self.toggle_blue_mode)
        t_layout.addWidget(self.btn_blue)

        t_layout.addStretch()
        layout.addWidget(self.toolbar_widget)

    def toggle_blue_mode(self):
        self.blue_mode = self.btn_blue.isChecked()
        self.scene.pen.setColor(QColor("#00aaff") if self.blue_mode else QColor("#ffcc00"))
        self.update_preview()

    def undo_sketch(self):
        if self.drawings:
            self.drawings.pop()
            self.update_preview()

    def on_tool_changed(self, tool_idx):
        btn = self.tool_group.button(tool_idx)
        self.current_tool = btn.property("tool_name")
        self.scene.arc_step = 0
        self.scene._cleanup_temp_items()

        cursors = {
            'select': Qt.CursorShape.ArrowCursor,
            'pen': Qt.CursorShape.CrossCursor,
            'line': Qt.CursorShape.CrossCursor,
            'arc': Qt.CursorShape.CrossCursor,
            'circle': Qt.CursorShape.CrossCursor,
            'eraser': Qt.CursorShape.BusyCursor,
        }
        self.view.setCursor(cursors.get(self.current_tool, Qt.CursorShape.ArrowCursor))

    def _build_sidebar(self, layout):
        group_elements = QGroupBox("Text Blocks")
        layout_elements = QVBoxLayout()
        self.msg_list = QListWidget()
        self.msg_list.setSelectionMode(QAbstractItemView.SelectionMode.SingleSelection)
        for m in self.messages: self.msg_list.addItem(m.name)
        self.msg_list.currentRowChanged.connect(self.on_msg_selected)
        layout_elements.addWidget(self.msg_list)

        row_btns = QHBoxLayout()
        btn_add = QPushButton("Add Text")
        btn_add.clicked.connect(self.add_msg)
        btn_rem = QPushButton("Remove Text")
        btn_rem.clicked.connect(self.remove_msg)
        btn_rem.setStyleSheet("color: #ff3333; border-color: #ff3333;")
        row_btns.addWidget(btn_add)
        row_btns.addWidget(btn_rem)
        layout_elements.addLayout(row_btns)
        group_elements.setLayout(layout_elements)
        layout.addWidget(group_elements)

        self.group_text = QGroupBox("Selected Text Properties")
        layout_text = QVBoxLayout()
        self.in_message = QTextEdit()
        self.in_message.setMinimumHeight(60)
        self.in_message.textChanged.connect(self.on_prop_changed)
        layout_text.addWidget(self.in_message)

        align_layout = QHBoxLayout()
        self.btn_align_left = QPushButton("Left")
        self.btn_align_center = QPushButton("Center")
        self.btn_align_right = QPushButton("Right")
        self.align_group = QButtonGroup(self)
        for btn in (self.btn_align_left, self.btn_align_center, self.btn_align_right):
            btn.setCheckable(True)
            self.align_group.addButton(btn)
            align_layout.addWidget(btn)
        self.align_group.buttonClicked.connect(self.on_prop_changed)
        layout_text.addLayout(align_layout)

        form_font = QFormLayout()
        self.in_start_x = self._make_double_spin(0, -1000, 1000, self.on_prop_changed)
        self.in_start_y = self._make_double_spin(0, -1000, 1000, self.on_prop_changed)
        self.in_letter_w = self._make_double_spin(0, 1, 500, self.on_prop_changed)
        self.in_letter_h = self._make_double_spin(0, 1, 500, self.on_prop_changed)
        self.in_space_char = self._make_double_spin(0, 0, 100, self.on_prop_changed)
        self.in_space_line = self._make_double_spin(0, 0, 500, self.on_prop_changed)

        form_font.addRow("Start X / Y:", self._pack_h(self.in_start_x, self.in_start_y))
        form_font.addRow("Letter W / H:", self._pack_h(self.in_letter_w, self.in_letter_h))
        form_font.addRow("Space Char/Line:", self._pack_h(self.in_space_char, self.in_space_line))
        layout_text.addLayout(form_font)
        self.group_text.setLayout(layout_text)
        layout.addWidget(self.group_text)

        self.group_sketch = QGroupBox("Selected Sketch Smoothing")
        layout_sketch = QVBoxLayout()
        self.lbl_smoothness = QLabel("Smoothing (RDP): 1.00 mm")
        layout_sketch.addWidget(self.lbl_smoothness)
        self.slider_smoothness = QSlider(Qt.Orientation.Horizontal)
        self.slider_smoothness.setRange(1, 100)
        self.slider_smoothness.setValue(20)
        self.slider_smoothness.valueChanged.connect(self.on_slider_changed)
        layout_sketch.addWidget(self.slider_smoothness)

        self.group_sketch.setLayout(layout_sketch)
        layout.addWidget(self.group_sketch)

        group_global = QGroupBox("Global Machine Settings")
        form_global = QFormLayout()

        self.in_paper_w = self._make_double_spin(250.0, 10, 2000, lambda: [self.update_preview(), self.fit_canvas()])
        self.in_paper_w.setSingleStep(10.0)
        self.in_paper_h = self._make_double_spin(200.0, 10, 2000, lambda: [self.update_preview(), self.fit_canvas()])
        self.in_paper_h.setSingleStep(10.0)
        form_global.addRow("Paper (X / Y):", self._pack_h(self.in_paper_w, self.in_paper_h))

        self.in_uframe = self._make_int_spin(8, 1, 100)
        self.in_utool = self._make_int_spin(9, 1, 100)
        form_global.addRow("UF / UT:", self._pack_h(self.in_uframe, self.in_utool))

        self.in_z_draw = self._make_double_spin(0.0, -100, 500)
        self.in_z_clear = self._make_double_spin(30.0, 0, 1000)
        form_global.addRow("Z Draw / Clear:", self._pack_h(self.in_z_draw, self.in_z_clear))

        self.in_draw_spd = QLineEdit("250mm/sec")
        self.in_transit_spd = QLineEdit("500mm/sec")
        self.in_plunge_spd = QLineEdit("50mm/sec")
        form_global.addRow("Draw Speed:", self.in_draw_spd)
        form_global.addRow("Transit / Plunge:", self._pack_h(self.in_transit_spd, self.in_plunge_spd))

        self.in_r = self._make_int_spin(10, 1, 200)
        self.in_pr = self._make_int_spin(10, 1, 100)
        form_global.addRow("Regs (R / PR):", self._pack_h(self.in_r, self.in_pr))

        group_global.setLayout(form_global)
        layout.addWidget(group_global)
        layout.addStretch()

    def _make_double_spin(self, default, min_val, max_val, callback=None):
        spin = NoScrollDoubleSpinBox()
        spin.setRange(min_val, max_val)
        spin.setSingleStep(1.0)
        spin.setValue(default)
        if callback: spin.valueChanged.connect(lambda _: callback())
        return spin

    def _make_int_spin(self, default, min_val, max_val):
        spin = NoScrollSpinBox()
        spin.setRange(min_val, max_val)
        spin.setSingleStep(1)
        spin.setValue(default)
        return spin

    def _pack_h(self, w1, w2):
        lay = QHBoxLayout()
        lay.setContentsMargins(0, 0, 0, 0)
        lay.addWidget(w1)
        lay.addWidget(w2)
        return lay

    def on_slider_changed(self, val):
        epsilon = val * 0.05
        self._is_updating_ui = True
        self.lbl_smoothness.setText(f"Smoothing (RDP): {epsilon:.2f} mm")
        self._is_updating_ui = False

        for d in self.drawings:
            if d.get('selected') and d.get('type') == 'freehand':
                d['epsilon'] = epsilon
                self.update_preview()
                break

    def select_stroke(self, s_id):
        """Selects a text block ('msg_<n>') or a sketch shape (its uuid); None clears the selection."""
        self.current_selection_id = s_id
        has_sel = False

        if s_id and s_id.startswith("msg_"):
            idx = int(s_id.split("_")[1])
            self.msg_list.blockSignals(True)
            self.msg_list.setCurrentRow(idx)
            self.msg_list.blockSignals(False)
            self.on_msg_selected(idx)
            has_sel = True

            # A text block is selected, so deselect every sketch shape
            for d in self.drawings:
                d['selected'] = False
        elif s_id:
            # A sketch shape is selected
            self.msg_list.blockSignals(True)
            self.msg_list.clearSelection()
            self.msg_list.setCurrentRow(-1)
            self.msg_list.blockSignals(False)
            self.group_text.setEnabled(False)

            for d in self.drawings:
                is_sel = d.get('id') == s_id
                d['selected'] = is_sel
                if is_sel and d.get('type') == 'freehand':
                    self.slider_smoothness.blockSignals(True)
                    self.slider_smoothness.setValue(int(d['epsilon'] / 0.05))
                    self.lbl_smoothness.setText(f"Smoothing (RDP): {d['epsilon']:.2f} mm")
                    self.slider_smoothness.blockSignals(False)
                    has_sel = True
        else:
            self.msg_list.blockSignals(True)
            self.msg_list.clearSelection()
            self.msg_list.setCurrentRow(-1)
            self.msg_list.blockSignals(False)
            self.group_text.setEnabled(False)
            for d in self.drawings:
                d['selected'] = False

        self.group_sketch.setEnabled(has_sel)
        self.update_preview()

    def add_msg(self):
        idx = len(self.messages) + 1
        m = TextModel(f"Block {idx}", f"New Text {idx}")
        self.messages.append(m)
        self.msg_list.addItem(m.name)
        self.msg_list.setCurrentRow(len(self.messages) - 1)
        self.select_stroke(f"msg_{len(self.messages) - 1}")
        self.update_preview()

    def remove_msg(self):
        idx = self.msg_list.currentRow()
        if idx >= 0:
            self.messages.pop(idx)
            self.msg_list.takeItem(idx)
            if self.messages:
                new_idx = max(0, idx - 1)
                self.msg_list.setCurrentRow(new_idx)
                self.select_stroke(f"msg_{new_idx}")
            else:
                self.select_stroke(None)
            self.update_preview()

    def on_msg_selected(self, idx):
        if idx < 0 or idx >= len(self.messages):
            self.group_text.setEnabled(False)
            return
        self.group_text.setEnabled(True)
        self._is_updating_ui = True
        m = self.messages[idx]
        self.in_message.setText(m.text)
        self.in_start_x.setValue(m.start_x)
        self.in_start_y.setValue(m.start_y)
        self.in_letter_w.setValue(m.letter_w)
        self.in_letter_h.setValue(m.letter_h)
        self.in_space_char.setValue(m.space_char)
        self.in_space_line.setValue(m.space_line)
        if m.align == 'center': self.btn_align_center.setChecked(True)
        elif m.align == 'right': self.btn_align_right.setChecked(True)
        else: self.btn_align_left.setChecked(True)
        self._is_updating_ui = False

        if self.current_selection_id != f"msg_{idx}":
            self.select_stroke(f"msg_{idx}")

    def on_prop_changed(self):
        if self._is_updating_ui: return
        idx = self.msg_list.currentRow()
        if idx < 0: return
        m = self.messages[idx]
        m.text = self.in_message.toPlainText()
        m.start_x = self.in_start_x.value()
        m.start_y = self.in_start_y.value()
        m.letter_w = self.in_letter_w.value()
        m.letter_h = self.in_letter_h.value()
        m.space_char = self.in_space_char.value()
        m.space_line = self.in_space_line.value()
        if self.btn_align_center.isChecked(): m.align = 'center'
        elif self.btn_align_right.isChecked(): m.align = 'right'
        else: m.align = 'left'
        self.update_preview()

    def apply_translation(self, shape_id, dx, dy):
        """Moves a text block or sketch shape after it was dragged on the canvas (screen Y is flipped)."""
        if str(shape_id).startswith("msg_"):
            idx = int(shape_id.split("_")[1])
            m = self.messages[idx]
            m.start_x += dx
            m.start_y -= dy
            if self.msg_list.currentRow() == idx:
                self._is_updating_ui = True
                self.in_start_x.setValue(m.start_x)
                self.in_start_y.setValue(m.start_y)
                self._is_updating_ui = False
        else:
            for d in self.drawings:
                if d.get('id') == shape_id:
                    if d['type'] == 'freehand':
                        d['points'] = [(x + dx, y - dy) for x, y in d['points']]
                    elif d['type'] == 'line':
                        d['p1'] = (d['p1'][0] + dx, d['p1'][1] - dy)
                        d['p2'] = (d['p2'][0] + dx, d['p2'][1] - dy)
                    elif d['type'] == 'arc':
                        d['p1'] = (d['p1'][0] + dx, d['p1'][1] - dy)
                        d['p2'] = (d['p2'][0] + dx, d['p2'][1] - dy)
                        d['pmid'] = (d['pmid'][0] + dx, d['pmid'][1] - dy)
                    elif d['type'] == 'circle':
                        d['center'] = (d['center'][0] + dx, d['center'][1] - dy)
        self.update_preview()

    def update_preview(self):
        """Rebuilds the robot program and redraws the canvas from the text blocks and sketches."""
        marker_vis = self.scene.snap_marker.isVisible()
        marker_pos = self.scene.snap_marker.pos()

        self.scene.clear()

        self.scene.snap_marker = QGraphicsEllipseItem(-4, -4, 8, 8)
        self.scene.snap_marker.setPen(QPen(QColor("#ffcc00"), 2))
        self.scene.snap_marker.setBrush(QBrush(QColor(255, 204, 0, 100)))
        self.scene.snap_marker.setZValue(1000)
        self.scene.addItem(self.scene.snap_marker)
        self.scene.snap_marker.setPos(marker_pos)
        if marker_vis: self.scene.snap_marker.show()
        else: self.scene.snap_marker.hide()

        paper_w = self.in_paper_w.value()
        paper_h = self.in_paper_h.value()

        paper_rect = QGraphicsPathItem()
        path = QPainterPath()
        path.addRect(0, 0, paper_w, paper_h)
        paper_rect.setPath(path)
        pen_paper = QPen(QColor("#333"))
        pen_paper.setWidth(2)
        pen_paper.setStyle(Qt.PenStyle.DashLine)
        paper_rect.setPen(pen_paper)
        self.scene.addItem(paper_rect)

        self.generator = FanucProgramGenerator(self.in_uframe.value(), self.in_utool.value())
        self.generator.begin_program(
            z_pr=self.in_pr.value(), z_r=self.in_r.value(), z_clear=self.in_z_clear.value(),
            transit_spd=self.in_transit_spd.text(), paper_w=paper_w, paper_h=paper_h
        )

        main_color = "#00aaff" if self.blue_mode else "#ffcc00"
        draw_color = "#00aaff" if self.blue_mode else "#eeeeee"
        sel_color = "#0055ff" if self.blue_mode else "#ff3333"

        pen_stroke = QPen(QColor(main_color))
        pen_stroke.setWidthF(1.5)
        pen_stroke.setJoinStyle(Qt.PenJoinStyle.RoundJoin)
        pen_stroke.setCapStyle(Qt.PenCapStyle.RoundCap)

        # Text blocks
        for idx, msg in enumerate(self.messages):
            strokes = self.generator.add_text_path(
                message=msg.text, start_x=msg.start_x, start_y=msg.start_y,
                z_draw=self.in_z_draw.value(), z_clear=self.in_z_clear.value(),
                letter_w=msg.letter_w, letter_h=msg.letter_h,
                space_char=msg.space_char, space_line=msg.space_line,
                draw_spd=self.in_draw_spd.text(), transit_spd=self.in_transit_spd.text(),
                plunge_spd=self.in_plunge_spd.text(), z_pr=self.in_pr.value(),
                align=msg.align, plunge_fast_gap=0.3
            )

            group = DraggableSketchItem(f"msg_{idx}", self.apply_translation)
            group.setData(0, f"msg_{idx}")

            for stroke in strokes:
                p = QPainterPath()
                for cmd in stroke:
                    if cmd[0] == 'start':
                        p.moveTo(cmd[1], paper_h - cmd[2])
                    elif cmd[0] == 'line':
                        p.lineTo(cmd[1], paper_h - cmd[2])
                    elif cmd[0] == 'arc':
                        psx, psy = p.currentPosition().x(), paper_h - p.currentPosition().y()
                        pts = self.scene._get_arc_points((psx, psy), (cmd[1], cmd[2]), (cmd[3], cmd[4]))
                        for pt in pts: p.lineTo(pt[0], paper_h - pt[1])
                    elif cmd[0] == 'circle':
                        cx, cy, rx, ry = cmd[1], cmd[2], cmd[3], cmd[4]
                        p.addEllipse(cx - rx, paper_h - (cy + ry), rx * 2, ry * 2)

                path_item = QGraphicsPathItem(p)
                path_item.setPen(pen_stroke)
                group.addToGroup(path_item)

            rect = group.boundingRect()
            if rect.width() > 0:
                is_sel = self.msg_list.currentRow() == idx
                if is_sel:
                    outline = QGraphicsRectItem(rect)
                    dashed_pen = QPen(QColor("#00aaff" if self.blue_mode else "#ff3333"))
                    dashed_pen.setWidth(1)
                    dashed_pen.setStyle(Qt.PenStyle.DashLine)
                    outline.setPen(dashed_pen)
                    group.addToGroup(outline)
            self.scene.addItem(group)

        # Sketch shapes
        pen_draw = QPen(QColor(draw_color))
        pen_draw.setWidthF(1.5)
        pen_draw.setJoinStyle(Qt.PenJoinStyle.RoundJoin)

        pen_sel = QPen(QColor(sel_color))
        pen_sel.setWidthF(2.5)

        opt_shapes = self.generator.add_shape_paths(
            self.drawings, self.in_z_draw.value(), self.in_z_clear.value(),
            self.in_draw_spd.text(), self.in_transit_spd.text(), self.in_plunge_spd.text(),
            self.in_pr.value(), 0.3
        )

        for shape in opt_shapes:
            s_id = shape['id']
            group = DraggableSketchItem(s_id, self.apply_translation)
            group.setData(0, s_id)
            p = QPainterPath()
            t = shape['type']

            if t == 'freehand' or t == 'line':
                pts = shape['points'] if t == 'freehand' else [shape['p1'], shape['p2']]
                first = True
                for rx, ry in pts:
                    sx, sy = rx, paper_h - ry
                    if first: p.moveTo(sx, sy); first = False
                    else: p.lineTo(sx, sy)
            elif t == 'circle':
                c, r = shape['center'], shape['radius']
                p.addEllipse(c[0] - r, (paper_h - c[1]) - r, r * 2, r * 2)
            elif t == 'arc':
                p1, p2, pmid = shape['p1'], shape['p2'], shape['pmid']
                p = self.scene._get_discretized_arc(p1, pmid, p2, paper_h)

            path_item = QGraphicsPathItem(p)
            path_item.setPen(pen_sel if shape['selected'] else pen_draw)
            group.addToGroup(path_item)

            rect = group.boundingRect()
            if shape['selected']:
                outline = QGraphicsRectItem(rect)
                dashed_pen = QPen(QColor("#00aaff" if self.blue_mode else "#ff3333"))
                dashed_pen.setWidth(1)
                dashed_pen.setStyle(Qt.PenStyle.DashLine)
                outline.setPen(dashed_pen)
                group.addToGroup(outline)
            else:
                # Invisible, slightly larger box so thin lines are easy to click
                rect.adjust(-5, -5, 5, 5)
                hitbox = QGraphicsRectItem(rect)
                hitbox.setPen(Qt.PenStyle.NoPen)
                hitbox.setBrush(QBrush(QColor(255, 255, 255, 0)))
                group.addToGroup(hitbox)

            self.scene.addItem(group)

        safe_x = self.messages[0].start_x if self.messages else 0.0
        safe_y = self.messages[0].start_y if self.messages else 0.0
        self.generator.end_program(start_x=safe_x, start_y=safe_y, z_clear=self.in_z_clear.value(), z_pr=self.in_pr.value())

    def save_file(self):
        self.update_preview()
        file_path, _ = QFileDialog.getSaveFileName(self, "Save Fanuc Program", "CUSTOM_WR.ls", "Fanuc ASCII Programs (*.ls);;All Files (*)")
        if not file_path:
            return

        prog_name = os.path.splitext(os.path.basename(file_path))[0].upper()
        ls_content = self.generator.build_file(prog_name)

        try:
            with open(file_path, "w") as f:
                f.write(ls_content)

            QMessageBox.information(self, "Success!",
                                    f"Program generated successfully!\nSaved to: {file_path}\nPoints: "
                                    f"{self.generator.point_id}\nLines: {self.generator.line_id}")
        except Exception as e:
            QMessageBox.critical(self, "Error", f"Could not save file:\n{str(e)}")


if __name__ == "__main__":
    app = QApplication(sys.argv)
    if os.path.exists(ICON_PATH):
        app.setWindowIcon(QIcon(ICON_PATH))
    else:
        app.setWindowIcon(app.style().standardIcon(QStyle.StandardPixmap.SP_ComputerIcon))
    window = FanucWriterApp()
    window.showMaximized()
    sys.exit(app.exec())
