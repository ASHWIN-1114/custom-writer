"""Toolpath simulator for FANUC .ls programs made by Custom Writer.

Reads the program exactly as the robot would - the /POS points and the
J / L / A / C motion lines in /MN - and replays it as an animated GIF:
pen-down moves leave ink, pen-up moves show as travel, and a status bar
shows the current program line, pen height and an estimated run time.

    python scripts/simulate_toolpath.py examples/CUSTOM_WR.ls docs/images/toolpath.gif
"""
import math
import os
import re
import sys

from PIL import Image, ImageDraw, ImageFont

JOINT_MAX_SPEED = 2000.0   # mm/s assumed for 100 % joint moves (estimate only)
PEN_DOWN_Z = 0.5           # below this height (mm) the pen touches the sheet
FINE_STOP = 0.15           # s the robot needs to decelerate and settle at a FINE point (estimate)

POS_RE = re.compile(r"P\[(\d+)\]\{.*?X\s*=\s*([-\d.]+)\s*mm,\s*Y\s*=\s*([-\d.]+)\s*mm,\s*Z\s*=\s*([-\d.]+)", re.S)
MOVE_RE = re.compile(r"^\s*(\d+):\s+([JLAC])\s+P\[(\d+)\](?:\s+P\[(\d+)\])?\s+(\S+)\s+(FINE|CNT\d+)")


# ----------------------------------------------------------------------------
# 1. Parse the program
# ----------------------------------------------------------------------------
def parse_ls(path):
    text = open(path, encoding="utf-8").read()
    mn = text.split("/MN", 1)[1].split("/POS", 1)[0]
    pos = text.split("/POS", 1)[1]
    points = {int(n): (float(x), float(y), float(z)) for n, x, y, z in POS_RE.findall(pos)}
    lines = [l.rstrip() for l in mn.strip("\n").splitlines()]
    return lines, points


def speed_of(token):
    if token.endswith("%"):
        return JOINT_MAX_SPEED * float(token[:-1]) / 100.0
    return float(token.split("mm/sec")[0])


# ----------------------------------------------------------------------------
# 2. Geometry: circle through three points
# ----------------------------------------------------------------------------
def arc_through(p1, pm, p2, step=1.0):
    """Points along the circular arc p1 -> pm -> p2 (Z interpolated)."""
    (x1, y1, z1), (xm, ym, _), (x2, y2, z2) = p1, pm, p2
    d = 2 * (x1 * (ym - y2) + xm * (y2 - y1) + x2 * (y1 - ym))
    if abs(d) < 1e-9:                       # the three points are in a line
        return [p1, p2]
    s1, sm, s2 = x1 * x1 + y1 * y1, xm * xm + ym * ym, x2 * x2 + y2 * y2
    cx = (s1 * (ym - y2) + sm * (y2 - y1) + s2 * (y1 - ym)) / d
    cy = (s1 * (x2 - xm) + sm * (x1 - x2) + s2 * (xm - x1)) / d
    r = math.hypot(x1 - cx, y1 - cy)
    a1, am, a2 = (math.atan2(y - cy, x - cx) for x, y in ((x1, y1), (xm, ym), (x2, y2)))

    def ccw(a, b):                           # angle from a to b going counter-clockwise
        return (b - a) % (2 * math.pi)

    sweep = ccw(a1, a2)
    if ccw(a1, am) > sweep:                  # the middle point is on the other side: go clockwise
        sweep -= 2 * math.pi
    n = max(2, int(abs(sweep) * r / step))
    return [(cx + r * math.cos(a1 + sweep * i / n), cy + r * math.sin(a1 + sweep * i / n),
             z1 + (z2 - z1) * i / n) for i in range(n + 1)]


# ----------------------------------------------------------------------------
# 3. Execute the program -> list of timed samples
# ----------------------------------------------------------------------------
def execute(lines, points):
    """Returns samples (x, y, z, t, line_index, phase) and the PAUSE time."""
    samples, t, cur, phase, pause_t = [], 0.0, None, "outline", None

    def go(path, speed, li):
        nonlocal t, cur
        for a, b in zip(path, path[1:]):
            t += math.dist(a, b) / speed
            samples.append((*b, t, li, phase))
        if MOVE_RE.match(lines[li]).group(6) == "FINE":
            t += FINE_STOP
            samples.append((*path[-1], t, li, phase))
        cur = path[-1]

    i = 0
    while i < len(lines):
        line = lines[i]
        if "PAUSE" in line:
            pause_t, phase = t, "draw"
            samples.append((*cur, t, i, "pause"))
        m = MOVE_RE.match(line)
        if not m:
            i += 1
            continue
        kind, p, p2, spd = m.group(2), int(m.group(3)), m.group(4), speed_of(m.group(5))
        target = points[p]
        if cur is None:                      # program start: begin at the first point
            cur = target
            samples.append((*cur, 0.0, i, phase))
        if kind in "JL":
            go(densify(cur, target), spd, i)
            i += 1
        elif kind == "C":                    # C P[mid] P[end]
            go(arc_through(cur, target, points[int(p2)]), spd, i)
            i += 1
        else:                                # a run of A moves: start, mid, end, mid, end ...
            run = []
            while i < len(lines) and (m := MOVE_RE.match(lines[i])) and m.group(2) == "A":
                run.append((points[int(m.group(3))], speed_of(m.group(5)), i))
                i += 1
            go(densify(cur, run[0][0]), run[0][1], run[0][2])
            k = 0
            while k + 2 < len(run):
                go(arc_through(run[k][0], run[k + 1][0], run[k + 2][0]), run[k + 2][1], run[k + 2][2])
                k += 2
            for pnt, s, li in run[k + 1:]:
                go(densify(cur, pnt), s, li)
    return samples, pause_t


def densify(a, b, step=1.0):
    n = max(1, int(math.dist(a, b) / step))
    return [tuple(a[j] + (b[j] - a[j]) * k / n for j in range(3)) for k in range(n + 1)]


# ----------------------------------------------------------------------------
# 4. Render
# ----------------------------------------------------------------------------
BG, PAPER, INK = (15, 15, 15), (250, 248, 242), (25, 45, 130)
YELLOW, RED, TRAVEL, OUTLINE, GREY = (255, 204, 0), (255, 51, 51), (240, 150, 40), (230, 175, 110), (150, 150, 150)


def font(names, size):
    for n in names:
        try:
            return ImageFont.truetype(n, size)
        except OSError:
            pass
    return ImageFont.load_default()


def render(ls_path, gif_path, png_path=None, frames=260, frame_ms=50):
    lines, points = parse_ls(ls_path)
    samples, pause_t = execute(lines, points)
    total = samples[-1][3]

    xs = [p[0] for p in points.values()]
    ys = [p[1] for p in points.values()]
    paper_w, paper_h = max(xs), max(ys)
    # gauge range = the travel (clear) height, the most common height above the sheet
    ups = [round(p[2], 1) for p in points.values() if p[2] > 1.0]
    zmax = max(set(ups), key=ups.count) if ups else 30.0
    scale, m, hud = 3.2, 26, 96
    W = int(paper_w * scale + 2 * m + 46)
    H = int(paper_h * scale + 2 * m + hud)
    sheet = (m, m, m + paper_w * scale, m + paper_h * scale)

    def px(x, y):
        return (m + x * scale, m + (paper_h - y) * scale)

    mono = font(["consolab.ttf", "consola.ttf", "DejaVuSansMono-Bold.ttf"], 15)
    bold = font(["segoeuib.ttf", "arialbd.ttf", "DejaVuSans-Bold.ttf"], 15)
    small = font(["segoeui.ttf", "arial.ttf", "DejaVuSans.ttf"], 12)

    canvas = Image.new("RGB", (W, H), BG)
    cd = ImageDraw.Draw(canvas)
    cd.rectangle(sheet, fill=PAPER)

    def advance(upto):
        """Draws samples up to index `upto` onto the persistent canvas."""
        for k in range(advance.done + 1, upto + 1):
            a, b = samples[k - 1], samples[k]
            if b[5] == "outline":
                if (k // 3) % 2 == 0:        # dashed: this is the trace in the air
                    cd.line([px(a[0], a[1]), px(b[0], b[1])], fill=OUTLINE, width=2)
            elif a[2] < PEN_DOWN_Z and b[2] < PEN_DOWN_Z:
                cd.line([px(a[0], a[1]), px(b[0], b[1])], fill=INK, width=3)
        advance.done = max(advance.done, upto)
    advance.done = 0

    def frame(idx, note=None):
        f = canvas.copy()
        d = ImageDraw.Draw(f)
        x, y, z, t, li, phase = samples[idx]
        down = z < PEN_DOWN_Z
        # current pen-up travel move, shown faintly
        if not down and phase == "draw":
            j = idx
            while j > 0 and samples[j - 1][2] >= PEN_DOWN_Z and samples[j - 1][4] == li:
                j -= 1
            d.line([px(*samples[j][:2]), px(x, y)], fill=TRAVEL, width=2)
        # pen marker
        cx, cy = px(x, y)
        r = 7 if down else 7 + min(z, 30) / 3
        d.ellipse([cx - r, cy - r, cx + r, cy + r], outline=RED if down else YELLOW, width=3)
        # Z gauge on the right
        gx0, gx1 = sheet[2] + 16, sheet[2] + 30
        gy0, gy1 = sheet[1] + 20, sheet[3]
        d.text((gx0 - 2, sheet[1]), "Z", font=small, fill=GREY)
        d.rectangle([gx0, gy0, gx1, gy1], outline=(70, 70, 70))
        zy = gy1 - (gy1 - gy0) * min(z, zmax) / zmax
        d.rectangle([gx0 + 2, min(zy, gy1 - 4), gx1 - 2, gy1 - 1], fill=RED if down else YELLOW)
        # status bar
        top = H - hud + 12
        d.text((m, top), lines[li].strip(), font=mono, fill=(235, 235, 235))
        chip = "PEN DOWN" if down else "PEN UP"
        d.rounded_rectangle([m, top + 26, m + 92, top + 48], radius=6, fill=RED if down else YELLOW)
        d.text((m + 46, top + 37), chip, font=bold, fill=(255, 255, 255) if down else BG, anchor="mm")
        d.text((m + 104, top + 30), f"Z = {z:5.1f} mm", font=mono, fill=(235, 235, 235))
        clock = f"{int(t // 60):02d}:{int(t % 60):02d} / {int(total // 60):02d}:{int(total % 60):02d} est."
        d.text((W - m, top + 30), clock, font=mono, fill=GREY, anchor="ra")
        if note:
            d.text((m + 250, top + 30), note, font=bold, fill=YELLOW)
        bar = [m, H - 18, W - m, H - 12]
        d.rectangle(bar, fill=(45, 45, 45))
        d.rectangle([bar[0], bar[1], bar[0] + (bar[2] - bar[0]) * t / total, bar[3]], fill=YELLOW)
        return f

    # pick frame times: a few for the outline trace, a pause hold, the rest for drawing
    idx_at = lambda T: next((k for k, s in enumerate(samples) if s[3] >= T), len(samples) - 1)
    outline_frames, hold = 24, 22
    times = [pause_t * k / outline_frames for k in range(1, outline_frames + 1)]
    draw_n = frames - outline_frames - hold
    times += [pause_t + (total - pause_t) * k / draw_n for k in range(1, draw_n + 1)]

    images = []
    for n, T in enumerate(times):
        k = idx_at(T)
        advance(k)
        images.append(frame(k))
        if n == outline_frames - 1:
            images += [frame(k, "PAUSE: check alignment, then Cycle Start")] * hold
    images += [frame(len(samples) - 1, "Done")] * 30

    pal = images[-1].quantize(colors=48, method=Image.Quantize.MEDIANCUT)
    gif = [im.quantize(palette=pal, dither=Image.Dither.NONE) for im in images]
    gif[0].save(gif_path, save_all=True, append_images=gif[1:], duration=frame_ms, loop=0, optimize=True)
    print(f"{gif_path}: {len(gif)} frames, program {len(lines)} lines, est. run time {total:.0f} s")

    if png_path:                              # the finished sheet: ink only
        out = Image.new("RGB", (int(paper_w * scale + 2 * m), int(paper_h * scale + 2 * m)), BG)
        od = ImageDraw.Draw(out)
        od.rectangle(sheet, fill=PAPER)
        for a, b in zip(samples, samples[1:]):
            if b[5] != "outline" and a[2] < PEN_DOWN_Z and b[2] < PEN_DOWN_Z:
                od.line([px(a[0], a[1]), px(b[0], b[1])], fill=INK, width=3)
        out.save(png_path)
        print(f"{png_path}: finished sheet")


if __name__ == "__main__":
    if len(sys.argv) < 3:
        sys.exit(__doc__)
    render(sys.argv[1], sys.argv[2], sys.argv[3] if len(sys.argv) > 3 else None)
