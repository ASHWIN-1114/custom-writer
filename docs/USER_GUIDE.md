# User Guide

This guide explains every part of the Custom Writer window. For setting up the robot itself, see [Robot Setup](ROBOT_SETUP.md).

![Custom Writer main window](images/app-text.png)

The window has three areas:

| Area | Purpose |
|---|---|
| **Sidebar** (left) | Text blocks, their properties, sketch smoothing and machine settings |
| **Toolbar** (middle) | Drawing tools, Undo and Blue mode |
| **Canvas** (right) | Live preview of the sheet. The status bar at the bottom shows the cursor position in mm. |

Everything on the canvas is in **millimetres**. The origin is the **bottom-left corner of the sheet**, with X to the right and Y up, exactly as the robot's user frame sees it. Every change rebuilds the robot program immediately, so the preview always matches what will be saved.

---

## 1. Text blocks

A layout can contain any number of independent text blocks, for example a title, a body and a date.

- **Add Text** creates a new block (named Block 2, Block 3, …) and selects it.
- **Remove Text** deletes the block selected in the list. Select a block first: the button does nothing while a sketch shape is selected.
- Click a block in the list, or click its text on the canvas, to edit it. The selected block gets a red dashed outline.

### Selected Text Properties

| Field | Meaning | Default |
|---|---|---|
| Text box | The text. Press Enter for a new line. | – |
| **Left / Center / Right** | Aligns lines against the block's widest line | Left |
| **Start X / Y** | Position of the block's first line (left edge, baseline) in mm | 20 / 180 |
| **Letter W / H** | Width and height of one letter cell in mm | 12 / 20 |
| **Space Char / Line** | Gap between letters, and between lines, in mm | 4 / 12 |

You can also **drag a block** on the canvas with the Select tool, and Start X / Y update to match.

### Supported characters

`A–Z`, `a–z`, `0–9`, space and `! ? ' -`. Any other character, including `.` and `,`, is drawn as `?`.

Letters are single-stroke vector shapes. Round parts (O, C, S, a, e, 0, 8 …) are drawn with the robot's real circular moves rather than many short lines, so they stay smooth at any size.

---

## 2. Sketch tools

![Sketch tools](images/app-sketch.png)

| Tool | How to use it |
|---|---|
| ⛶ **Select** | Click a text block or shape to select it. Drag it to move it. Click empty space to clear the selection. |
| ✎ **Pen** | Hold the mouse button and draw freehand. The stroke is simplified automatically (see *Smoothing*). |
| 📏 **Line** | Press at the start, drag, and release at the end. The status bar shows the length. |
| ⌒ **Arc** | 1. Press at the arc's start. 2. Drag and release at its end. 3. Move the mouse to bend the arc and click the point it should pass through. |
| ⭕ **Circle** | Press at the centre, drag outwards, and release. The status bar shows the radius. Circles smaller than 1 mm are ignored. |
| ✖ **Erase** | Click or drag over a sketch shape to delete it. Text blocks are not erased: use *Remove Text* for those. |
| ↩ **Undo** | Removes the most recently added sketch shape. |
| 🔵 **Blue** | Shows the preview in blue colours. This doesn't change the robot program. |

**Snapping:** while drawing, the cursor snaps to existing endpoints (line and arc ends, freehand stroke ends, circle centres) within 6 mm. A yellow ring marks the snap point. Use it to join shapes precisely.

### Selected Sketch Smoothing

Freehand strokes are simplified with the Ramer–Douglas–Peucker algorithm before they become robot moves. Fewer points means a smoother, faster drawing.

- Select a freehand stroke, then move the slider.
- The tolerance ranges from **0.05 mm** (keeps almost every point) to **5 mm** (very simplified). New strokes start at 1.00 mm.

---

## 3. Global Machine Settings

![Blue mode with a circle selected](images/app-blue.png)

| Setting | Meaning | Default |
|---|---|---|
| **Paper (X / Y)** | Sheet size in mm. The robot traces this outline before drawing. | 250 × 200 |
| **UF / UT** | User frame and tool frame numbers on the controller | 8 / 9 |
| **Z Draw / Clear** | Pen height while drawing, and travel height between strokes (mm, in the user frame) | 0 / 30 |
| **Draw Speed** | Linear speed while the pen is down | `250mm/sec` |
| **Transit / Plunge** | Speed in the air, and speed for the final approach onto the sheet | `500mm/sec` / `50mm/sec` |
| **Regs (R / PR)** | Data register and position register used for the live Z offset | 10 / 10 |

Speeds are written into the program exactly as typed, so use FANUC syntax such as `200mm/sec`. Joint moves between strokes always use `30%`.

---

## 4. Saving the program

Click **GENERATE & SAVE PROGRAM** and choose a file name. The program name inside the file is the file name in capitals: `custom_wr.ls` becomes `CUSTOM_WR`. Keep it short, start it with a letter, and use only letters, digits and `_`, as the controller expects.

After saving, a message shows how many points and lines the program contains. Continue with [Robot Setup](ROBOT_SETUP.md) to run it.
