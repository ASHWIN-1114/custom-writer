

https://github.com/user-attachments/assets/24ba3e1d-d115-4bdc-b677-7de43383bdc1

<div align="center">

<img src="assets/pen_icon.png" alt="" width="96">

# Custom Writer

**Turn text and sketches into FANUC robot programs that draw them with a pen.**

[![Download](https://img.shields.io/github/v/release/ASHWIN-1114/custom-writer?label=download&color=ffcc00)](https://github.com/ASHWIN-1114/custom-writer/releases/latest)
![Windows](https://img.shields.io/badge/platform-Windows-0078D6?logo=windows&logoColor=white)
![FANUC](https://img.shields.io/badge/robot-FANUC-FFCC00)
![Python](https://img.shields.io/badge/built%20with-Python%20%7C%20Qt-3776AB?logo=python&logoColor=white)

<img src="assets/app-text.png" alt="Custom Writer main window" width="900">

</div>

---

Custom Writer is a Windows app for laying out text and simple drawings on a sheet. It turns them into a **FANUC robot program** that makes an industrial robot draw the design with a pen or marker.

### ▶ See it run on a robot

<p align="center">
<a href="https://github.com/ASHWIN-1114/custom-writer/raw/main/assets/roboguide-run.mp4"><img src="assets/roboguide-run.png" alt="Video: FANUC ROBOGUIDE running the generated program" width="900"></a><br>
<sub>The demo program running on a simulated FANUC ER-4iA in ROBOGUIDE. The teach pendant shows each program line as it executes. <a href="https://github.com/ASHWIN-1114/custom-writer/raw/main/assets/roboguide-run.mp4"><b>Download the full video (3 min, 5 MB)</b></a></sub>
</p>

<table>
<tr>
<td width="50%" align="center"><b>Simulated robot run</b><br><sub>Generated program <a href="demo/CUSTOM_WR.ls"><code>CUSTOM_WR.ls</code></a></sub><br><br><img src="assets/toolpath.gif" alt="Simulated robot run" width="100%"></td>
<td width="50%" align="center"><b>Result on paper</b><br><sub>All pen-down moves of the same program</sub><br><br><img src="assets/robot-output.png" alt="Drawn result" width="100%"></td>
</tr>
</table>

<p align="center">
<img src="assets/roboguide.png" alt="Generated program loaded in FANUC ROBOGUIDE" width="900"><br>
<sub>The same program loaded in FANUC ROBOGUIDE on an ER-4iA robot, showing every taught point in user frame 8</sub>
</p>

## Features

**Design**
- Multiple text blocks, each with its own position, letter size, spacing and alignment
- Sketch tools: freehand pen, line, arc, circle, eraser, undo
- Snapping to join shapes precisely
- Adjustable smoothing for freehand strokes
- Drag and drop to move any block or shape, with a live preview in millimetres

**Robot program**
- Safety trace: the robot first traces the sheet outline in the air, then pauses so the alignment can be checked
- Live pen pressure: the pen height can be adjusted while it draws by changing one register (`R[10]`)
- Smooth curves: round letters, arcs and circles use the robot's circular moves
- Clean corners: smooth joins are blended, sharp corners stop exactly
- Two-speed plunge: fast down to just above the sheet, then slowly onto it

<p align="center">
<img src="assets/app-sketch.png" alt="Sketch tools with a freehand stroke selected" width="900"><br>
<sub>Sketch tools: a freehand stroke is selected, with its smoothing slider on the left</sub>
</p>

## Download

1. Go to the [latest release](https://github.com/ASHWIN-1114/custom-writer/releases/latest).
2. Download `Custom_Writer.exe`.
3. Double-click it to run. Nothing needs to be installed.

> Windows may show a *"Windows protected your PC"* warning because the app isn't code-signed. Click **More info → Run anyway**.

## How it works

```mermaid
flowchart LR
    A["Design<br/>text + drawings"] --> B["Points<br/>positions on the<br/>sheet in mm"]
    B --> C[".ls file<br/>points + moves<br/>written as a program"]
    C --> D["ROBOGUIDE<br/>load .ls<br/>save as .tp"]
    D --> E["Controller<br/>load .tp<br/>via USB"]
    E --> F["Run<br/>robot draws"]
```

1. **Design:** type text and draw sketches in Custom Writer.
2. **Points:** every letter and line is converted into a sequence of points on the sheet, in millimetres.
3. **.ls file:** **GENERATE & SAVE PROGRAM** writes the points and the robot moves between them into a FANUC program file (`.ls`).
4. **ROBOGUIDE:** the `.ls` file is loaded into FANUC ROBOGUIDE and saved as a `.tp` file, the format the controller runs.
5. **Controller:** the `.tp` file is copied to a USB stick and loaded on the robot controller.
6. **Run:** the robot draws the design.

## Under the hood

**User interface**
- Python with PySide6 (Qt): an interactive canvas (`QGraphicsScene`) with drag and drop and a live preview that is rebuilt on every change
- Packaged into a single Windows `.exe` with PyInstaller

**From design to points**
- Custom single-stroke font: each character is defined as lines, arcs and circles inside a 0–1 letter box, then scaled to the chosen letter size and placed by spacing and alignment
- Sketch geometry: lines, circles and three-point arcs (the circle through start, middle and end point)
- Freehand strokes are simplified with the Ramer–Douglas–Peucker algorithm, which removes points that lie within a set distance of a straight line
- Coordinate conversion from screen pixels (Y down) to sheet millimetres (Y up), matching the robot's user frame

**From points to the robot program**
- Every stroke becomes: joint move above the start, fast approach, slow plunge, drawing moves, lift
- Linear (`L`) moves for lines, arc (`A`) moves for arcs and circle (`C`) moves for circles
- `FINE` or `CNT100` termination chosen from the angle between consecutive segments
- Pen height offset through a position register (`Offset,PR[10]`) that is set from a data register (`R[10]`) at runtime
- Output as a FANUC ASCII program: numbered instructions (`/MN`) and taught positions (`/POS`)
