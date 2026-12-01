# Robot Setup

How to prepare a FANUC robot to run programs made with Custom Writer.

> ⚠️ **Safety first.** Always run a new program in **T1 mode** at reduced speed, with *Z Draw* raised a few millimetres above the sheet. Make sure nobody is inside the robot's working area.

## 1. Mount the pen

Use a holder that lets the pen slide back slightly (a spring or foam sleeve). That way, small height errors press the pen a little harder instead of breaking it or the sheet.

## 2. Teach the tool frame (UTOOL)

Teach a tool frame with its origin at the **pen tip**, for example with the three-point or six-point method. Enter its number in the app under **UF / UT** (default UT 9).

## 3. Teach the user frame (UFRAME)

Teach a user frame on the sheet with the three-point method:

| Point | Where |
|---|---|
| Origin | **Bottom-left corner** of the sheet |
| X direction | A point along the bottom edge (sheet width) |
| Y direction | A point along the left edge (sheet height) |

Enter its number in the app (default UF 8). The app's X/Y coordinates are then exactly the sheet's coordinates in mm, and Z = 0 is the sheet surface.

**Orientation:** every point is written with `W = P = R = 0` and configuration `N U T, 0, 0, 0`. Before the first run, jog to `P[1]` in T1 and check that the pen is perpendicular to the sheet at that orientation. If it isn't, re-teach the frames or adjust the tool frame so it is.

## 4. Convert the program in ROBOGUIDE and load it

Custom Writer saves the program as a **`.ls` file**, a readable text version of a FANUC program. The controller runs the binary **`.tp`** format, so convert it first in **FANUC ROBOGUIDE**:

1. Open your ROBOGUIDE workcell, using the same robot model as the real one.
2. Load the `.ls` file into the virtual robot's programs. ROBOGUIDE converts it to a TP program, which then appears in the virtual teach pendant's program list.
3. Optional but recommended: run it in ROBOGUIDE first to check reach and the drawing path.
4. Save or export the program as **`<NAME>.tp`**, for example from the virtual controller's file menu, or by copying it from the workcell's robot folder.
5. Copy the `.tp` file to a USB stick.
6. On the real teach pendant, go to **MENU → FILE**, select the USB device (`UD1:`), and **Load** the `.tp` file.

> If your controller has the *ASCII Upload* option, it can load the `.ls` file directly and you can skip ROBOGUIDE.

## 5. What the program does

[`examples/CUSTOM_WR.ls`](../examples/CUSTOM_WR.ls) is a complete example. Its main steps:

```text
   1:  UFRAME_NUM=8 ;
   2:  UTOOL_NUM=9 ;
   3:  ! Setup On-The-Fly Z Offset ;
   4:  PR[10]=LPOS ;              <- PR[10] becomes a pure Z offset:
   7:  PR[10,3]=R[10] ;           <-   Z = value of R[10], everything else 0
  11:  ! Trace Outline ;
  12:  J P[1] 30% FINE Offset,PR[10] ;
  13:  L P[2] 500mm/sec FINE ...  <- trace the sheet corners at clear height
  17:  PAUSE ;                    <- check the alignment, then press Cycle Start
  18:  ! Text Block ;
  19:  J P[6] 30% FINE ...        <- move above the stroke start
  20:  L P[7] 500mm/sec FINE ...  <- fast down to 0.3 mm above the sheet
  21:  L P[8] 50mm/sec FINE ...   <- slow plunge onto the sheet
  22:  L P[9] 250mm/sec FINE ...  <- draw
  23:  L P[10] 500mm/sec FINE ... <- lift to clear height
  ...
       ! Sketch Shapes ;
  ...
       ! Retreat ;                <- 100 mm above the clear height
```

- Every move uses `Offset,PR[10]`, so changing **R[10]** shifts the whole drawing up or down, even while it runs.
- Corners sharper than 45° (text) or 65° (sketches) stop exactly (`FINE`). Smooth joins blend (`CNT100`) so the robot doesn't hesitate.
- Arcs use FANUC `A` (circular arc) moves, and full circles use four `C` (circular) moves.

## 6. Running it

1. Set `R[10] = 0` (DATA → Registers).
2. Select the program, switch to **T1**, and step through or run it at low override.
3. The robot traces the sheet outline in the air and stops at **PAUSE**. Check that the outline matches the sheet.
4. Press Cycle Start to draw.
5. Adjust the pressure while it runs:
   - `R[10] = -1.0` presses the pen **1 mm deeper**.
   - Positive values lift it.

   This assumes the user frame's +Z points up, away from the sheet.

## Troubleshooting

| Problem | Likely cause and fix |
|---|---|
| Drawing is mirrored or rotated | The user frame's X/Y points were taught in the wrong order. Re-teach with X along the width and Y along the height. |
| Pen doesn't touch the sheet | The sheet isn't flat, or Z = 0 is wrong. Lower *Z Draw* or set `R[10]` to a negative value. |
| Lines are blotchy at corners | Lower *Draw Speed*, or use a pen that bleeds less. |
| Position or configuration error on load | Use a robot reachable with `N U T` at `W = P = R = 0`, or re-teach the frames (see step 3). |
| Program name rejected | Rename the file to a short name made of letters, digits and `_`, starting with a letter. |
