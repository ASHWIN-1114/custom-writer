<div align="center">

<img src="assets/pen_icon.png" alt="" width="96">

# Custom Writer

**Turn text and sketches into FANUC robot programs that draw them with a pen.**

[![Download](https://img.shields.io/github/v/release/ASHWIN-1114/custom-writer?label=download&color=ffcc00)](https://github.com/ASHWIN-1114/custom-writer/releases/latest)
![Windows](https://img.shields.io/badge/platform-Windows-0078D6?logo=windows&logoColor=white)
![FANUC](https://img.shields.io/badge/robot-FANUC-FFCC00)
![Python](https://img.shields.io/badge/built%20with-Python%20%7C%20Qt-3776AB?logo=python&logoColor=white)

<img src="docs/images/app-text.png" alt="Custom Writer main window" width="900">

</div>

---

Custom Writer is a Windows app for laying out text and simple drawings on a sheet. It turns them into a **FANUC robot program** that makes an industrial robot draw your design with a pen or marker. Each move is planned for smooth, clean strokes.

<table>
<tr>
<td width="50%" align="center"><b>Simulated robot run</b><br><sub>Replayed line by line from the generated program <a href="examples/CUSTOM_WR.ls"><code>CUSTOM_WR.ls</code></a></sub><br><br><img src="docs/images/toolpath.gif" alt="Simulated robot run" width="100%"></td>
<td width="50%" align="center"><b>The result on paper</b><br><sub>Every pen-down move of the same program</sub><br><br><img src="docs/images/robot-output.png" alt="What the robot draws" width="100%"></td>
</tr>
</table>

## ✨ Features

**Design**
- 🔤 **Multiple text blocks**, each with its own position, letter size, spacing and alignment
- ✏️ **Sketch tools:** freehand pen, line, arc, circle, eraser, undo
- 🧲 **Snapping** to join shapes precisely
- 〰️ **Adjustable smoothing** for freehand strokes
- 🖱️ **Drag and drop** to move any block or shape. Everything is shown live in millimetres.

**Robot program**
- 🛡️ **Safety trace:** the robot first traces the sheet outline in the air, then pauses so you can check alignment
- 🎚️ **Live pen pressure:** press harder or lighter while it draws, by changing one register (`R[10]`)
- ⭕ **Smooth curves:** round letters, arcs and circles use the robot's real circular moves
- 🏁 **Clean corners:** smooth joins flow continuously, sharp corners stop exactly
- ⬇️ **Gentle plunge:** fast down to just above the sheet, then slow onto it

<p align="center">
<img src="docs/images/app-sketch.png" alt="Sketch tools with a freehand stroke selected" width="900"><br>
<sub>Sketch tools: a freehand stroke is selected, with its smoothing slider on the left</sub>
</p>

## 📥 Download

1. Go to the [**latest release**](https://github.com/ASHWIN-1114/custom-writer/releases/latest).
2. Download **`Custom_Writer.exe`**.
3. Double-click it to run. Nothing needs to be installed.

> Windows may show a *"Windows protected your PC"* warning because the app isn't code-signed. Click **More info → Run anyway**.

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

## 🔧 Under the hood

- **Desktop app** in Python with PySide6 (Qt), packaged into a single `.exe` with PyInstaller
- **Single-stroke vector font** designed for pen drawing, plus the Ramer–Douglas–Peucker algorithm to reduce freehand strokes to fewer points
- **Motion planning** into FANUC moves: joint (`J`), linear (`L`), arc (`A`) and circle (`C`), with `FINE` or `CNT100` chosen from the corner angle
- **Toolpath simulator** that reads the `.ls` program back and replays it (the animation above)
