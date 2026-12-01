"""Regenerates the images in docs/images/ from the real app.

Opens Custom Writer off-screen with a demo layout, saves window screenshots,
a rendering of what the robot draws, and an animated toolpath GIF.

    pip install -r requirements-dev.txt pillow
    python scripts/make_docs_media.py
"""
import math
import os
import sys

os.environ.setdefault("QT_QPA_PLATFORM", "offscreen")
if sys.platform == "win32":
    # The off-screen renderer needs to be told where the system fonts are
    os.environ.setdefault("QT_QPA_FONTDIR", os.path.join(os.environ.get("WINDIR", r"C:\Windows"), "Fonts"))
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, "src"))
OUT = os.path.join(ROOT, "docs", "images")
os.makedirs(OUT, exist_ok=True)

from PIL import Image, ImageDraw  # noqa: E402
from PySide6.QtWidgets import QApplication  # noqa: E402

import main as app_mod  # noqa: E402

PAPER_W, PAPER_H = 250.0, 200.0


def wave(x0, x1, y, amp, n=60):
    return [(x0 + (x1 - x0) * i / n, y + amp * math.sin(i / n * 4 * math.pi)) for i in range(n + 1)]


def build_demo(w):
    """Fills the app with a demo: three text blocks and one of each sketch shape."""
    m = w.messages[0]
    m.text, m.start_x, m.start_y, m.letter_w, m.letter_h, m.align = "Custom Writer", 18.0, 160.0, 13.0, 22.0, "left"
    w.add_msg()
    m = w.messages[1]
    m.text, m.start_x, m.start_y, m.letter_w, m.letter_h, m.align = "Hello robot!", 18.0, 115.0, 9.0, 15.0, "left"
    w.add_msg()
    m = w.messages[2]
    m.text, m.start_x, m.start_y, m.letter_w, m.letter_h, m.space_char = "2026", 175.0, 20.0, 9.0, 15.0, 3.0
    w.drawings[:] = [
        {'type': 'line', 'id': 'line', 'p1': (18.0, 148.0), 'p2': (232.0, 148.0), 'selected': False},
        {'type': 'freehand', 'id': 'wave', 'points': wave(18.0, 150.0, 75.0, 12.0), 'epsilon': 0.5, 'selected': False},
        {'type': 'circle', 'id': 'circle', 'center': (195.0, 85.0), 'radius': 26.0, 'selected': False},
        {'type': 'arc', 'id': 'arc', 'p1': (30.0, 30.0), 'p2': (130.0, 30.0), 'pmid': (80.0, 52.0), 'selected': False},
    ]


def settle(app, n=10):
    for _ in range(n):
        app.processEvents()


def screenshot(app, w, name):
    w.fit_canvas()
    settle(app)
    w.grab().save(os.path.join(OUT, name))
    print("saved", name)


def stroke_polylines(w):
    """Returns the pen-down polylines in the order the robot draws them (paper mm, Y up)."""
    scene = w.scene
    gen = app_mod.FanucProgramGenerator(8, 9)
    kw = dict(z_draw=0.0, z_clear=30.0, draw_spd="", transit_spd="", plunge_spd="", z_pr=10, plunge_fast_gap=0.3)
    polys = []
    for msg in w.messages:
        strokes = gen.add_text_path(message=msg.text, start_x=msg.start_x, start_y=msg.start_y,
                                    letter_w=msg.letter_w, letter_h=msg.letter_h, space_char=msg.space_char,
                                    space_line=msg.space_line, align=msg.align, **kw)
        for stroke in strokes:
            pts = []
            for cmd in stroke:
                if cmd[0] in ('start', 'line'):
                    pts.append((cmd[1], cmd[2]))
                elif cmd[0] == 'arc' and pts:
                    pts += scene._get_arc_points(pts[-1], (cmd[1], cmd[2]), (cmd[3], cmd[4]))
                elif cmd[0] == 'circle':
                    cx, cy, rx, ry = cmd[1:5]
                    # Robot starts at the top and goes clockwise
                    pts += [(cx + rx * math.sin(t / 32 * 2 * math.pi), cy + ry * math.cos(t / 32 * 2 * math.pi)) for t in range(33)]
            if len(pts) > 1:
                polys.append(pts)
    for shape in gen.add_shape_paths(w.drawings, **kw):
        t = shape['type']
        if t == 'freehand':
            polys.append(list(shape['points']))
        elif t == 'line':
            polys.append([shape['p1'], shape['p2']])
        elif t == 'circle':
            (cx, cy), r = shape['center'], shape['radius']
            polys.append([(cx + r * math.cos(a / 40 * 2 * math.pi), cy + r * math.sin(a / 40 * 2 * math.pi)) for a in range(41)])
        elif t == 'arc':
            polys.append([shape['p1']] + scene._get_arc_points(shape['p1'], shape['pmid'], shape['p2']))
    return polys


def render_toolpath(polys):
    """Saves an animated GIF of the robot drawing, and a still PNG of the finished sheet."""
    scale, margin = 3.2, 24
    W, H = int(PAPER_W * scale + 2 * margin), int(PAPER_H * scale + 2 * margin)

    def px(p):
        return (margin + p[0] * scale, margin + (PAPER_H - p[1]) * scale)

    def base():
        img = Image.new("RGB", (W, H), (15, 15, 15))
        d = ImageDraw.Draw(img)
        d.rectangle([margin, margin, W - margin, H - margin], fill=(250, 248, 242))
        return img

    # Split all strokes into small steps so the animation moves at a steady pen speed
    steps = []
    prev_end = None
    for poly in polys:
        if prev_end is not None:
            steps.append(("travel", prev_end, poly[0]))
        for a, b in zip(poly, poly[1:]):
            n = max(1, int(math.hypot(b[0] - a[0], b[1] - a[1]) / 3))
            for i in range(n):
                p = (a[0] + (b[0] - a[0]) * i / n, a[1] + (b[1] - a[1]) * i / n)
                q = (a[0] + (b[0] - a[0]) * (i + 1) / n, a[1] + (b[1] - a[1]) * (i + 1) / n)
                steps.append(("draw", p, q))
        prev_end = poly[-1]

    ink, travel = (20, 40, 120), (230, 140, 0)
    canvas = base()
    cd = ImageDraw.Draw(canvas)
    frames, per_frame = [], max(1, len(steps) // 110)
    for k, (kind, a, b) in enumerate(steps):
        if kind == "draw":
            cd.line([px(a), px(b)], fill=ink, width=3)
        if k % per_frame == 0 or k == len(steps) - 1:
            f = canvas.copy()
            fd = ImageDraw.Draw(f)
            if kind == "travel":
                fd.line([px(a), px(b)], fill=travel, width=1)
            x, y = px(b)
            fd.ellipse([x - 6, y - 6, x + 6, y + 6], outline=(255, 204, 0), width=3)
            frames.append(f.convert("P", palette=Image.ADAPTIVE, colors=32))
    frames += [canvas.convert("P", palette=Image.ADAPTIVE, colors=32)] * 25
    frames[0].save(os.path.join(OUT, "toolpath.gif"), save_all=True, append_images=frames[1:],
                   duration=45, loop=0, optimize=True)
    canvas.save(os.path.join(OUT, "robot-output.png"))
    print("saved toolpath.gif (%d frames) and robot-output.png" % len(frames))


def main():
    app = QApplication([])
    w = app_mod.FanucWriterApp()
    w.resize(1600, 950)
    w.show()
    settle(app)
    build_demo(w)

    w.select_stroke("msg_0")
    screenshot(app, w, "app-text.png")

    w.on_tool_changed(1)
    w.tool_group.button(1).setChecked(True)
    w.select_stroke("wave")
    w.lbl_status.setText("X: 96.4  Y: 81.2")
    screenshot(app, w, "app-sketch.png")

    w.btn_blue.click()
    w.select_stroke("circle")
    screenshot(app, w, "app-blue.png")
    w.btn_blue.click()

    render_toolpath(stroke_polylines(w))


if __name__ == "__main__":
    main()
