# Architecture

Custom Writer has two modules:

- [`src/fanuc_writer.py`](../src/fanuc_writer.py) is the **program generator**. It is pure Python with no GUI, and is fully covered by the tests.
- [`src/main.py`](../src/main.py) is the **PySide6 desktop app**: the canvas, sketch tools and settings.

## Data flow

```mermaid
flowchart LR
    U([User edits text,<br/>draws, changes settings]) --> P["FanucWriterApp.update_preview()"]
    P --> G[New FanucProgramGenerator]
    G --> B["begin_program()<br/>frames, Z offset,<br/>outline trace, PAUSE"]
    B --> T["add_text_path()<br/>for each text block"]
    T --> S["add_shape_paths()<br/>RDP-simplified sketches"]
    S --> E["end_program()<br/>retreat"]
    T -. strokes .-> C[Canvas redraw]
    S -. optimized shapes .-> C
    E --> F["build_file()"] --> L[(PROGRAM.ls)]
```

The program is rebuilt on **every change**, so the canvas always shows exactly what will be saved. **GENERATE & SAVE** calls `update_preview()` one more time, then writes `build_file()` to disk.

## `fanuc_writer.py`

| Name | Role |
|---|---|
| `point_line_distance()` | Perpendicular distance from a point to a line segment |
| `rdp(points, epsilon)` | Ramer–Douglas–Peucker simplification of freehand strokes |
| `FanucProgramGenerator` | Builds the `/MN` instructions and `/POS` points of one program |
| `.font` | The vector font (see below) |
| `.begin_program()` | `UFRAME_NUM`/`UTOOL_NUM`, live Z offset (`PR[m]` follows `R[n]`), outline trace, `PAUSE` |
| `.add_text_path()` | Lays out text (alignment, letter widths) and emits moves. Returns the strokes for the preview. |
| `.add_shape_paths()` | Emits moves for freehand strokes, lines, circles and arcs. Returns the simplified shapes. |
| `.end_program()` | Retreats 100 mm above the clear height |
| `.build_file(name)` | Assembles the complete ASCII `.ls` file (`/PROG`, `/ATTR`, `/MN`, `/POS`, `/END`) |

### Motion strategy

Every stroke follows the same pattern:

1. **J** (joint move) to above the stroke start, at clear height
2. **L** fast down to `z_draw + 0.3 mm` (`plunge_fast_gap`)
3. **L** (or **A** if the stroke starts with an arc) at plunge speed onto the sheet
4. Drawing moves:
   - `L` for lines
   - `A` for arcs (mid point, then end point)
   - four `C` moves for circles
5. **L** lift to clear height

Blending: a point uses `CNT100` unless one of these applies, in which case it uses `FINE`:
- it is the last point of the stroke
- the next move is an arc
- the turn angle is larger than 45° (text) or 65° (sketches)

### Font format

Each character is a list of strokes. Each stroke is a list of commands in a **normalised letter cell**: `x` runs from 0 to 1 across the letter width, `y` from 0 to 1 across the letter height, and negative `y` reaches below the baseline for descenders like `g` and `p`.

| Command | Meaning |
|---|---|
| `('start', x, y)` | Pen down here |
| `('line', x, y)` | Straight line to (x, y) |
| `('arc', mx, my, ex, ey)` | Circular arc through (mx, my) ending at (ex, ey) |
| `('circle', cx, cy, rx, ry)` | Full circle or ellipse. A stroke with a circle has no `start`. |

How wide a character is depends on its strokes (`_get_char_width`), which gives proportional spacing. To **add a character**, add an entry to `self.font`, for example:

```python
'.': [[('circle', 0.5, 0.03, 0.03, 0.03)]],
```

## `main.py`

| Class | Role |
|---|---|
| `TextModel` | Plain data for one text block: text, position, letter size, spacing, alignment |
| `InteractiveScene` | `QGraphicsScene` subclass that implements the sketch tools, endpoint snapping (6 mm), the three-click arc, the eraser and selection |
| `DraggableSketchItem` | Group of canvas items for one block or shape. When a drag ends it calls `apply_translation()` and snaps back to (0, 0). |
| `FanucWriterApp` | Main window: sidebar, toolbar, selection handling, `update_preview()`, `save_file()` |
| `NoScrollDoubleSpinBox`, `NoScrollSpinBox` | Spin boxes that ignore the mouse wheel, so scrolling the sidebar never changes values by accident |

### Sketch data

Sketches are stored as plain dictionaries in `FanucWriterApp.drawings`:

```python
{'type': 'freehand', 'id': uuid, 'points': [(x, y), ...], 'epsilon': 1.0, 'selected': bool}
{'type': 'line',     'id': uuid, 'p1': (x, y), 'p2': (x, y), 'selected': bool}
{'type': 'circle',   'id': uuid, 'center': (x, y), 'radius': r, 'selected': bool}
{'type': 'arc',      'id': uuid, 'p1': (x, y), 'p2': (x, y), 'pmid': (x, y), 'selected': bool}
```

Each canvas group stores its id with `setData(0, id)`. Text blocks use the id `msg_<index>`.

### Coordinates

- The model and robot program use **paper mm with Y up**.
- Qt's scene uses **Y down**.
- The app converts between them with `view_y = paper_h - y` whenever it draws, and the reverse in `get_snapped_pos()`.

## Tests and tooling

| Path | Purpose |
|---|---|
| `tests/test_fanuc_writer.py` | Generator tests: file structure, outline and PAUSE, font fallback, circular moves, alignment, RDP, shapes |
| `scripts/build_exe.bat` | Builds `dist/Custom_Writer.exe` with PyInstaller (bundles `assets/`) |
| `scripts/make_docs_media.py` | Regenerates the screenshots and the toolpath GIF in `docs/images/` from the real app |
| `.github/workflows/build.yml` | On every push: runs the tests and builds the .exe. On a `v*` tag: attaches the .exe to the GitHub Release. |
