"""Regenerates the README images and the example program from the real app.

Opens Custom Writer off-screen with a demo layout, saves window screenshots,
saves the program the app generates to examples/CUSTOM_WR.ls, then replays
that exact file with the toolpath simulator.

    pip install -r requirements-dev.txt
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
sys.path.insert(0, os.path.join(ROOT, "scripts"))
OUT = os.path.join(ROOT, "docs", "images")
os.makedirs(OUT, exist_ok=True)

from PySide6.QtWidgets import QApplication  # noqa: E402

import main as app_mod  # noqa: E402
import simulate_toolpath  # noqa: E402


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

    # Save exactly what "GENERATE & SAVE PROGRAM" would write, then replay it
    w.select_stroke(None)
    ls_path = os.path.join(ROOT, "examples", "CUSTOM_WR.ls")
    with open(ls_path, "w", newline="\n") as f:
        f.write(w.generator.build_file("CUSTOM_WR"))
    print("saved", ls_path)
    simulate_toolpath.render(ls_path, os.path.join(OUT, "toolpath.gif"), os.path.join(OUT, "robot-output.png"))


if __name__ == "__main__":
    main()
