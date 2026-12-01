<div align="center">

<img src="assets/pen_icon.png" alt="" width="96">

# Custom Writer

**Turn text and sketches into FANUC robot programs that draw them with a pen.**

[![Build](https://github.com/ASHWIN-1114/custom-writer/actions/workflows/build.yml/badge.svg)](https://github.com/ASHWIN-1114/custom-writer/actions/workflows/build.yml)
[![Release](https://img.shields.io/github/v/release/ASHWIN-1114/custom-writer?color=ffcc00)](https://github.com/ASHWIN-1114/custom-writer/releases/latest)
![Python](https://img.shields.io/badge/python-3.10%2B-3776AB?logo=python&logoColor=white)
![PySide6](https://img.shields.io/badge/GUI-PySide6%20(Qt%206)-41CD52?logo=qt&logoColor=white)
![FANUC](https://img.shields.io/badge/robot-FANUC%20TP%20(.ls)-FFCC00)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

<img src="docs/images/app-text.png" alt="Custom Writer main window" width="900">

</div>

---

Custom Writer is a Windows desktop app for laying out text and simple drawings on a sheet. It then generates a ready-to-run **FANUC Teach Pendant program** (`.ls`) that makes an industrial robot draw them with a pen or marker. Each move is planned for smooth, clean strokes: circular moves for round letters, blending on smooth joins, exact stops on sharp corners, and a live adjustment for pen pressure.

<table>
<tr>
<td width="50%" align="center"><b>The robot's toolpath</b><br><sub>Pen-down strokes in blue, moves in the air in orange</sub><br><br><img src="docs/images/toolpath.gif" alt="Animated toolpath" width="100%"></td>
<td width="50%" align="center"><b>The result on paper</b><br><sub>Rendered from the generated program</sub><br><br><img src="docs/images/robot-output.png" alt="What the robot draws" width="100%"></td>
</tr>
</table>

## ✨ Features

**Design**
- 🔤 **Multiple text blocks**, each with its own position, letter size, spacing and alignment
- ✏️ **Sketch tools:** freehand pen, line, three-click arc, circle, eraser, undo
- 🧲 **Endpoint snapping** for joining shapes precisely
- 〰️ **Freehand smoothing** with the Ramer–Douglas–Peucker algorithm, adjustable per stroke
- 🖱️ **Drag and drop** to move any block or shape. Everything is shown live in millimetres.

**Robot program**
- 🛡️ **Safety trace:** traces the sheet outline in the air, then `PAUSE`s so you can check alignment
- 🎚️ **Live pen pressure:** every move is offset by `PR[n]`, which follows a data register, so you can change `R[10]` while it draws
- ⭕ **Real arcs and circles** (`A` and `C` moves), not polygons
- 🏁 **Smart blending:** `CNT100` through smooth joins, `FINE` on sharp corners
- ⬇️ **Two-speed plunge:** fast to 0.3 mm above the sheet, then slow onto it

<p align="center">
<img src="docs/images/app-sketch.png" alt="Sketch tools with a freehand stroke selected" width="900"><br>
<sub>Sketch tools: a freehand stroke is selected, with its smoothing slider on the left</sub>
</p>

## 🚀 Quick start

### Option A: download the app
Get **`Custom_Writer.exe`** from the [latest release](https://github.com/ASHWIN-1114/custom-writer/releases/latest) and run it. No installation is needed.

### Option B: run from source
```bash
git clone https://github.com/ASHWIN-1114/custom-writer.git
cd custom-writer
pip install -r requirements.txt
python src/main.py
```

Then follow the steps in **How it works** below.

## ⚙️ How it works

```mermaid
flowchart LR
    A["✏️ Design<br/>text + drawings"] --> B["📍 Points<br/>converted to robot<br/>positions in mm"]
    B --> C["📄 .ls file<br/>points + moves<br/>written as a program"]
    C --> D["🖥️ ROBOGUIDE<br/>load .ls<br/>save as .tp"]
    D --> E["💾 Controller<br/>load .tp<br/>via USB"]
    E --> F["🤖 Run<br/>robot draws"]
```

1. **Design:** type text and draw sketches in Custom Writer.
2. **Points:** the app turns every letter and line into a sequence of points on the sheet, in millimetres.
3. **.ls file:** click **GENERATE & SAVE PROGRAM**. The points and the robot moves between them are hard-coded into a FANUC program file (`.ls`).
4. **ROBOGUIDE:** load the `.ls` file into FANUC ROBOGUIDE and save it as a `.tp` file, the format the controller runs.
5. **Controller:** copy the `.tp` file to a USB stick and load it on the robot controller.
6. **Run:** run the program. The robot draws your design with the pen.

Step-by-step robot instructions are in [Robot Setup](docs/ROBOT_SETUP.md).

## 📚 Documentation

| Document | Contents |
|---|---|
| [User Guide](docs/USER_GUIDE.md) | Every panel, tool and setting in the app |
| [Robot Setup](docs/ROBOT_SETUP.md) | Teaching frames, loading the program, running it safely, troubleshooting |
| [Architecture](docs/ARCHITECTURE.md) | Code structure, data flow, motion strategy, font format |
| [Changelog](CHANGELOG.md) | Version history |

## 🗂️ Project structure

```
custom-writer/
├── src/
│   ├── main.py              # PySide6 GUI: canvas, sketch tools, sidebar
│   └── fanuc_writer.py      # Program generator: font, RDP, motion planning, .ls output
├── tests/                   # pytest tests for the generator
├── examples/CUSTOM_WR.ls    # Sample generated program
├── docs/                    # Guides and images
├── scripts/
│   ├── build_exe.bat        # Builds the Windows .exe (PyInstaller)
│   └── make_docs_media.py   # Regenerates the screenshots and GIF
└── .github/workflows/       # CI: tests, .exe build, release upload
```

## 🛠️ For developers

Only needed if you want to change the code. To just use the app, download the .exe above.

| Command | What it does |
|---|---|
| `pip install -r requirements-dev.txt` | Installs the extra tools below (pytest, PyInstaller, Pillow) |
| `pytest` | Runs the automatic tests that check the generated programs are correct |
| `scripts\build_exe.bat` | Packages the app into a single `dist\Custom_Writer.exe` |
| `python scripts/make_docs_media.py` | Re-takes the screenshots and the GIF on this page |

Every push to GitHub runs the tests and builds the .exe automatically (the **Build** badge at the top shows the result). Pushing a version tag such as `v1.0.1` also publishes a new release with the .exe attached.

## ⚠️ Safety

Industrial robots are dangerous. Always test new programs in **T1 mode** at reduced speed, with the pen raised above the sheet, and keep clear of the working area. The software is provided as is, without warranty. See [LICENSE](LICENSE).

## 📄 License

[MIT](LICENSE)
