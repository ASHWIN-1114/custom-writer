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

| Sketch tools and smoothing | Blue mode |
|:---:|:---:|
| <img src="docs/images/app-sketch.png" alt="Sketch tools" width="100%"> | <img src="docs/images/app-blue.png" alt="Blue mode" width="100%"> |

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

Then:
1. Type your text and draw your sketch.
2. Click **GENERATE & SAVE PROGRAM**.
3. Load the `.ls` file onto the robot. See [Robot Setup](docs/ROBOT_SETUP.md).

## ⚙️ How it works

```mermaid
flowchart LR
    A([Text blocks<br/>+ sketches]) --> B[Layout in mm<br/>vector font · RDP]
    B --> C[Motion planning<br/>J / L / A / C moves<br/>FINE vs CNT100]
    C --> D[(PROGRAM.ls)]
    D --> E[FANUC controller]
    E --> F([✎ Pen on paper])
```

Every change in the app rebuilds the program, so the preview always matches what gets saved. An excerpt from [`examples/CUSTOM_WR.ls`](examples/CUSTOM_WR.ls):

```text
  11:  ! Trace Outline ;
  12:  J P[1] 30% FINE Offset,PR[10] ;
  17:  PAUSE ;
  18:  ! Text Block ;
  20:  L P[7] 500mm/sec FINE Offset,PR[10] ;   ! fast approach
  21:  L P[8] 50mm/sec FINE Offset,PR[10] ;    ! slow plunge
  22:  L P[9] 250mm/sec FINE Offset,PR[10] ;   ! draw
```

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

## 🛠️ Development

```bash
pip install -r requirements-dev.txt
pytest                           # run the tests
scripts\build_exe.bat            # build dist\Custom_Writer.exe
python scripts/make_docs_media.py   # refresh docs/images
```

Pushing a tag such as `v1.0.1` makes GitHub Actions build the .exe and attach it to a release.

## ⚠️ Safety

Industrial robots are dangerous. Always test new programs in **T1 mode** at reduced speed, with the pen raised above the sheet, and keep clear of the working area. The software is provided as is, without warranty. See [LICENSE](LICENSE).

## 📄 License

[MIT](LICENSE)
