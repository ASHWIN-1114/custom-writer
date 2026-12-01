"""FANUC TP program generator for Custom Writer: vector font, path planning and .ls output."""
import datetime
import math
import sys

def point_line_distance(point, start, end):
    """Perpendicular distance (mm) from point to the line through start and end."""
    if start == end:
        return math.hypot(point[0] - start[0], point[1] - start[1])

    x0, y0 = point
    x1, y1 = start
    x2, y2 = end

    num = abs((y2 - y1) * x0 - (x2 - x1) * y0 + x2 * y1 - y2 * x1)
    den = math.hypot(y2 - y1, x2 - x1)

    if den == 0:
        return math.hypot(x0 - x1, y0 - y1)
    return num / den

def rdp(points, epsilon):
    """Simplifies a polyline with the Ramer-Douglas-Peucker algorithm (epsilon = tolerance in mm)."""
    if len(points) < 3:
        return points

    dmax = 0.0
    index = 0
    end = len(points) - 1

    for i in range(1, end):
        d = point_line_distance(points[i], points[0], points[end])
        if d > dmax:
            index = i
            dmax = d

    if dmax > epsilon:
        left = rdp(points[:index + 1], epsilon)
        right = rdp(points[index:], epsilon)
        return left[:-1] + right
    else:
        return [points[0], points[end]]

class FanucProgramGenerator:
    """Builds one FANUC ASCII TP program (.ls) that draws text and sketches with a pen.

    Call begin_program(), then add_text_path() / add_shape_paths(), then end_program(),
    and finally build_file(). All coordinates are mm in the user frame (sheet origin
    at the bottom-left, Y up)."""
    def __init__(self, uframe, utool):
        self.uframe = uframe
        self.utool = utool
        self.lines = []
        self.positions = []
        self.point_id = 0
        self.line_id = 0

        self.config = "'N U T, 0, 0, 0'"
        self.W = 0.0
        self.P = 0.0
        self.R = 0.0

        self.font = {
            'A': [[('start', 0.1, 0), ('line', 0.5, 1), ('line', 0.9, 0)], [('start', 0.3, 0.5), ('line', 0.7, 0.5)]],
            'B': [[('start', 0.1, 0), ('line', 0.1, 1), ('line', 0.6, 1), ('arc', 0.9, 0.75, 0.6, 0.5), ('line', 0.1, 0.5), ('line', 0.6, 0.5), ('arc', 0.9, 0.25, 0.6, 0), ('line', 0.1, 0)]],
            'C': [[('start', 0.9, 1.0), ('line', 0.5, 1.0), ('arc', 0.1, 0.5, 0.5, 0.0), ('line', 0.9, 0.0)]],
            'D': [[('start', 0.1, 0), ('line', 0.1, 1), ('line', 0.5, 1), ('arc', 0.9, 0.5, 0.5, 0), ('line', 0.1, 0)]],
            'E': [[('start', 0.9, 1), ('line', 0.1, 1), ('line', 0.1, 0), ('line', 0.9, 0)], [('start', 0.1, 0.5), ('line', 0.7, 0.5)]],
            'F': [[('start', 0.9, 1), ('line', 0.1, 1), ('line', 0.1, 0)], [('start', 0.1, 0.5), ('line', 0.7, 0.5)]],
            'G': [[('start', 0.9, 1.0), ('line', 0.5, 1.0), ('arc', 0.1, 0.5, 0.5, 0.0), ('line', 0.9, 0.0), ('line', 0.9, 0.5), ('line', 0.5, 0.5)]],
            'H': [[('start', 0.1, 1), ('line', 0.1, 0)], [('start', 0.9, 1), ('line', 0.9, 0)], [('start', 0.1, 0.5), ('line', 0.9, 0.5)]],
            'I': [[('start', 0.5, 1), ('line', 0.5, 0)], [('start', 0.2, 1), ('line', 0.8, 1)], [('start', 0.2, 0), ('line', 0.8, 0)]],
            'J': [[('start', 0.8, 1), ('line', 0.8, 0.2), ('arc', 0.5, -0.1, 0.2, 0.2)]],
            'K': [[('start', 0.1, 1), ('line', 0.1, 0)], [('start', 0.8, 1), ('line', 0.1, 0.5), ('line', 0.8, 0)]],
            'L': [[('start', 0.1, 1), ('line', 0.1, 0), ('line', 0.9, 0)]],
            'M': [[('start', 0.1, 0), ('line', 0.1, 1), ('line', 0.5, 0.5), ('line', 0.9, 1), ('line', 0.9, 0)]],
            'N': [[('start', 0.1, 0), ('line', 0.1, 1), ('line', 0.9, 0), ('line', 0.9, 1)]],
            'O': [[('circle', 0.5, 0.5, 0.4, 0.5)]],
            'P': [[('start', 0.1, 0), ('line', 0.1, 1), ('line', 0.5, 1), ('arc', 0.9, 0.75, 0.5, 0.5), ('line', 0.1, 0.5)]],
            'Q': [[('circle', 0.45, 0.5, 0.35, 0.5)], [('start', 0.6, 0.3), ('line', 0.9, 0)]],
            'R': [[('start', 0.1, 0), ('line', 0.1, 1), ('line', 0.5, 1), ('arc', 0.9, 0.75, 0.5, 0.5), ('line', 0.1, 0.5)], [('start', 0.4, 0.5), ('line', 0.9, 0)]],
            'S': [[('start', 0.8, 0.7), ('arc', 0.5, 1.0, 0.2, 0.7), ('line', 0.8, 0.3), ('arc', 0.5, 0.0, 0.2, 0.3)]],
            'T': [[('start', 0.1, 1), ('line', 0.9, 1)], [('start', 0.5, 1), ('line', 0.5, 0)]],
            'U': [[('start', 0.1, 1), ('line', 0.1, 0.3), ('arc', 0.5, 0, 0.9, 0.3), ('line', 0.9, 1)]],
            'V': [[('start', 0.1, 1), ('line', 0.5, 0), ('line', 0.9, 1)]],
            'W': [[('start', 0.1, 1), ('line', 0.3, 0), ('line', 0.5, 0.5), ('line', 0.7, 0), ('line', 0.9, 1)]],
            'X': [[('start', 0.1, 1), ('line', 0.9, 0)], [('start', 0.1, 0), ('line', 0.9, 1)]],
            'Y': [[('start', 0.1, 1), ('line', 0.5, 0.5), ('line', 0.9, 1)], [('start', 0.5, 0.5), ('line', 0.5, 0)]],
            'Z': [[('start', 0.1, 1), ('line', 0.9, 1), ('line', 0.1, 0), ('line', 0.9, 0)]],
            ' ': [],
            'a': [[('start', 0.9, 0.4), ('arc', 0.5, 0.5, 0.1, 0.25), ('arc', 0.5, 0, 0.9, 0.1)], [('start', 0.9, 0.5), ('line', 0.9, 0)]],
            'b': [[('start', 0.2, 1), ('line', 0.2, 0)], [('start', 0.2, 0.5), ('line', 0.5, 0.5), ('arc', 0.8, 0.25, 0.5, 0), ('line', 0.2, 0)]],
            'c': [[('start', 0.75, 0.5), ('arc', 0.25, 0.25, 0.75, 0.0)]],
            'd': [[('start', 0.8, 1), ('line', 0.8, 0)], [('start', 0.8, 0.5), ('line', 0.5, 0.5), ('arc', 0.2, 0.25, 0.5, 0), ('line', 0.8, 0)]],
            'e': [[('start', 0.2, 0.25), ('line', 0.8, 0.25), ('arc', 0.5, 0.5, 0.2, 0.25), ('arc', 0.5, 0.0, 0.8, 0.1)]],
            'f': [[('start', 0.7, 0.9), ('arc', 0.5, 1, 0.3, 0.9), ('line', 0.3, 0)], [('start', 0.1, 0.5), ('line', 0.6, 0.5)]],
            'g': [[('start', 0.8, 0.5), ('line', 0.5, 0.5), ('arc', 0.2, 0.25, 0.5, 0), ('line', 0.8, 0)], [('start', 0.8, 0.5), ('line', 0.8, -0.2), ('arc', 0.5, -0.4, 0.2, -0.2)]],
            'h': [[('start', 0.2, 1), ('line', 0.2, 0)], [('start', 0.2, 0.4), ('arc', 0.5, 0.5, 0.8, 0.4), ('line', 0.8, 0)]],
            'i': [[('start', 0.5, 0.5), ('line', 0.5, 0)], [('circle', 0.5, 0.7, 0.05, 0.05)]],
            'j': [[('start', 0.5, 0.5), ('line', 0.5, -0.2), ('arc', 0.3, -0.4, 0.1, -0.2)], [('circle', 0.5, 0.75, 0.05, 0.05)]],
            'k': [[('start', 0.2, 1), ('line', 0.2, 0)], [('start', 0.8, 0.5), ('line', 0.2, 0.2), ('line', 0.8, 0)]],
            'l': [[('start', 0.5, 1), ('line', 0.5, 0)]],
            'm': [[('start', 0.1, 0.5), ('line', 0.1, 0)], [('start', 0.1, 0.4), ('arc', 0.3, 0.5, 0.5, 0.4), ('line', 0.5, 0)], [('start', 0.5, 0.4), ('arc', 0.7, 0.5, 0.9, 0.4), ('line', 0.9, 0)]],
            'n': [[('start', 0.2, 0.5), ('line', 0.2, 0)], [('start', 0.2, 0.4), ('arc', 0.5, 0.5, 0.8, 0.4), ('line', 0.8, 0)]],
            'o': [[('circle', 0.5, 0.25, 0.35, 0.25)]],
            'p': [[('start', 0.2, 0.5), ('line', 0.2, -0.4)], [('start', 0.2, 0.5), ('line', 0.5, 0.5), ('arc', 0.8, 0.25, 0.5, 0), ('line', 0.2, 0)]],
            'q': [[('start', 0.8, 0.5), ('line', 0.8, -0.4)], [('start', 0.8, 0.5), ('line', 0.5, 0.5), ('arc', 0.2, 0.25, 0.5, 0), ('line', 0.8, 0)]],
            'r': [[('start', 0.2, 0.5), ('line', 0.2, 0)], [('start', 0.2, 0.3), ('arc', 0.5, 0.5, 0.8, 0.4)]],
            's': [[('start', 0.7, 0.35), ('arc', 0.5, 0.5, 0.3, 0.35), ('line', 0.7, 0.15), ('arc', 0.5, 0.0, 0.3, 0.15)]],
            't': [[('start', 0.5, 0.8), ('line', 0.5, 0.1), ('arc', 0.6, 0, 0.8, 0.1)], [('start', 0.2, 0.5), ('line', 0.8, 0.5)]],
            'u': [[('start', 0.2, 0.5), ('line', 0.2, 0.1), ('arc', 0.5, 0, 0.8, 0.1), ('line', 0.8, 0.5)]],
            'v': [[('start', 0.2, 0.5), ('line', 0.5, 0), ('line', 0.8, 0.5)]],
            'w': [[('start', 0.1, 0.5), ('line', 0.3, 0), ('line', 0.5, 0.3), ('line', 0.7, 0), ('line', 0.9, 0.5)]],
            'x': [[('start', 0.2, 0.5), ('line', 0.8, 0)], [('start', 0.2, 0), ('line', 0.8, 0.5)]],
            'y': [[('start', 0.9, 0.5), ('line', 0.5, 0.0)], [('start', 0.1, 0.5), ('line', 0.5, 0.0), ('line', 0.3, -0.4)]],
            'z': [[('start', 0.2, 0.5), ('line', 0.8, 0.5), ('line', 0.2, 0), ('line', 0.8, 0)]],
            '0': [[('circle', 0.5, 0.5, 0.35, 0.5)], [('start', 0.8, 0.9), ('line', 0.2, 0.1)]],
            '1': [[('start', 0.3, 0.8), ('line', 0.5, 1), ('line', 0.5, 0)], [('start', 0.2, 0), ('line', 0.8, 0)]],
            '2': [[('start', 0.2, 0.8), ('arc', 0.5, 1, 0.8, 0.8), ('arc', 0.8, 0.6, 0.2, 0), ('line', 0.8, 0)]],
            '3': [[('start', 0.2, 0.8), ('arc', 0.5, 1, 0.8, 0.75), ('arc', 0.6, 0.6, 0.4, 0.5), ('arc', 0.8, 0.25, 0.5, 0), ('arc', 0.2, 0.1, 0.2, 0.2)]],
            '4': [[('start', 0.8, 0), ('line', 0.8, 1), ('line', 0.1, 0.3), ('line', 1, 0.3)]],
            '5': [[('start', 0.8, 1.0), ('line', 0.2, 1.0), ('line', 0.2, 0.6), ('arc', 0.8, 0.3, 0.2, 0.0)]],
            '6': [[('start', 0.78, 1.0), ('arc', 0.35, 0.83, 0.1, 0.5)], [('circle', 0.42, 0.32, 0.32, 0.32)]],
            '7': [[('start', 0.1, 1), ('line', 0.9, 1), ('line', 0.3, 0)]],
            '8': [[('circle', 0.5, 0.75, 0.25, 0.25)], [('circle', 0.5, 0.25, 0.3, 0.25)]],
            '9': [[('circle', 0.58, 0.68, 0.32, 0.32)], [('start', 0.22, 0.0), ('arc', 0.58, 0.15, 0.83, 0.44)]],
            '!': [[('start', 0.5, 1), ('line', 0.5, 0.2)], [('circle', 0.5, 0, 0.05, 0.05)]],
            '?': [[('start', 0.2, 0.6), ('arc', 0.5, 1.1, 0.8, 0.7), ('arc', 0.8, 0.4, 0.5, 0.3), ('line', 0.5, 0.15)], [('circle', 0.5, 0, 0.05, 0.05)]],
            "'": [[('start', 0.5, 1), ('line', 0.5, 0.8)]],
            '-': [[('start', 0.2, 0.5), ('line', 0.8, 0.5)]],
        }

    def _get_char_width(self, char):
        if char == ' ': return 0.4
        if char not in self.font: return 1.0
        strokes = self.font[char]
        if not strokes: return 0.4

        max_x = 0.0
        for stroke in strokes:
            for cmd in stroke:
                if cmd[0] == 'start' or cmd[0] == 'line':
                    max_x = max(max_x, cmd[1])
                elif cmd[0] == 'arc':
                    max_x = max(max_x, cmd[1], cmd[3])
                elif cmd[0] == 'circle':
                    max_x = max(max_x, cmd[1] + cmd[3])
        return max_x if max_x > 0 else 0.2

    def add_instruction(self, instruction):
        """Appends one numbered /MN line; the trailing ' ;' is added automatically."""
        self.line_id += 1
        self.lines.append(f"{self.line_id:4d}:  {instruction} ;")

    def create_point(self, x, y, z):
        """Adds a /POS point at (x, y, z) mm and returns its P[] number."""
        self.point_id += 1
        pos_str = (
            f"P[{self.point_id}]{{\n"
            f"   GP1:\n"
            f"    UF : {self.uframe}, UT : {self.utool},      CONFIG : {self.config},\n"
            f"    X = {x:9.3f}  mm,   Y = {y:9.3f}  mm,   Z = {z:9.3f}  mm,\n"
            f"    W = {self.W:9.3f} deg,   P = {self.P:9.3f} deg,   R = {self.R:9.3f} deg\n"
            f"}};"
        )
        self.positions.append(pos_str)
        return self.point_id

    def begin_program(self, z_pr, z_r, z_clear, transit_spd, paper_w, paper_h):
        """Sets the frames, makes PR[z_pr] a live Z offset taken from R[z_r], traces the sheet outline
        at clear height and pauses so the operator can check the alignment."""
        self.add_instruction(f"UFRAME_NUM={self.uframe}")
        self.add_instruction(f"UTOOL_NUM={self.utool}")
        self.add_instruction("! Setup On-The-Fly Z Offset")
        self.add_instruction(f"PR[{z_pr}]=LPOS")
        self.add_instruction(f"PR[{z_pr},1]=0")
        self.add_instruction(f"PR[{z_pr},2]=0")
        self.add_instruction(f"PR[{z_pr},3]=R[{z_r}]")
        self.add_instruction(f"PR[{z_pr},4]=0")
        self.add_instruction(f"PR[{z_pr},5]=0")
        self.add_instruction(f"PR[{z_pr},6]=0")
        self.add_instruction("! Trace Outline")
        corners = [(0.0, 0.0), (paper_w, 0.0), (paper_w, paper_h), (0.0, paper_h), (0.0, 0.0)]
        self.add_instruction(f"J P[{self.create_point(*corners[0], z_clear)}] 30% FINE Offset,PR[{z_pr}]")
        for i in range(1, len(corners)):
            self.add_instruction(f"L P[{self.create_point(*corners[i], z_clear)}] {transit_spd} FINE Offset,PR[{z_pr}]")
        self.add_instruction("PAUSE")

    def add_text_path(self, message, start_x, start_y, z_draw, z_clear, letter_w, letter_h,
                      space_char, space_line, draw_spd, transit_spd, plunge_spd, z_pr, align,
                      plunge_fast_gap):
        """Emits the moves for a (multi-line) text block and returns its strokes for the preview.

        start_x/start_y is the first line's left baseline; letter_w/letter_h the letter cell size;
        align is 'left', 'center' or 'right'. Speeds are FANUC strings such as '250mm/sec'."""
        self.add_instruction("! Text Block")
        lines = message.split('\n')

        def get_line_width(text_line):
            if not text_line: return 0
            w = sum(self._get_char_width(c) * letter_w for c in text_line)
            w += space_char * (len(text_line) - 1)
            return w

        def get_cmd_endpoint(cmd):
            if cmd[0] in ('start', 'line'): return (cmd[1], cmd[2])
            elif cmd[0] == 'arc': return (cmd[3], cmd[4])
            elif cmd[0] == 'circle': return (cmd[1], cmd[2] + cmd[4])
            return None

        max_width = max([get_line_width(l) for l in lines]) if lines else 0
        current_y = start_y
        generated_strokes = []

        for line in lines:
            line_w = get_line_width(line)
            if align == 'center': current_x = start_x + (max_width - line_w) / 2.0
            elif align == 'right': current_x = start_x + (max_width - line_w)
            else: current_x = start_x

            for char in line:
                if char not in self.font: char = '?'
                actual_cw = self._get_char_width(char)

                for stroke in self.font[char]:
                    phys_stroke = []
                    for cmd in stroke:
                        if cmd[0] == 'start':
                            phys_stroke.append(('start', current_x + cmd[1] * letter_w, current_y + cmd[2] * letter_h))
                        elif cmd[0] == 'line':
                            phys_stroke.append(('line', current_x + cmd[1] * letter_w, current_y + cmd[2] * letter_h))
                        elif cmd[0] == 'arc':
                            phys_stroke.append(('arc', current_x + cmd[1] * letter_w, current_y + cmd[2] * letter_h,
                                                current_x + cmd[3] * letter_w, current_y + cmd[4] * letter_h))
                        elif cmd[0] == 'circle':
                            phys_stroke.append(('circle', current_x + cmd[1] * letter_w, current_y + cmd[2] * letter_h,
                                                cmd[3] * letter_w, cmd[4] * letter_h))

                    generated_strokes.append(phys_stroke)

                    if not phys_stroke: continue
                    first = phys_stroke[0]
                    if first[0] == 'start': sx, sy = first[1], first[2]
                    elif first[0] == 'circle': sx, sy = first[1], first[2] + first[4]
                    else: continue

                    self.add_instruction(f"J P[{self.create_point(sx, sy, z_clear)}] 30% FINE Offset,PR[{z_pr}]")
                    self.add_instruction(f"L P[{self.create_point(sx, sy, z_draw + plunge_fast_gap)}] {transit_spd} FINE Offset,PR[{z_pr}]")

                    # Plunge with a circular move if the stroke starts with an arc
                    first_motion = phys_stroke[1] if len(phys_stroke) > 1 else None
                    plunge_type = 'A' if first_motion and first_motion[0] == 'arc' else 'L'

                    self.add_instruction(f"{plunge_type} P[{self.create_point(sx, sy, z_draw)}] {plunge_spd} FINE Offset,PR[{z_pr}]")

                    for i in range(len(phys_stroke)):
                        cmd = phys_stroke[i]
                        if cmd[0] == 'start':
                            continue

                        # Blend through smooth joins, stop exactly on sharp corners
                        blend = 'CNT100'

                        if i == len(phys_stroke) - 1:
                            blend = 'FINE'
                        else:
                            next_cmd = phys_stroke[i + 1]

                            # Stop before an arc so the circular move starts cleanly
                            if next_cmd[0] == 'arc':
                                blend = 'FINE'
                            else:
                                prev_p = get_cmd_endpoint(phys_stroke[i - 1])
                                curr_p = get_cmd_endpoint(cmd)
                                next_p = get_cmd_endpoint(next_cmd)

                                if prev_p and curr_p and next_p:
                                    turn_angle = self._get_turn_angle(prev_p, curr_p, next_p)

                                    if turn_angle > 45.0:
                                        blend = 'FINE'

                        if cmd[0] == 'line':
                            # A line that leads into an arc must use circular motion (A)
                            next_cmd = phys_stroke[i + 1] if i + 1 < len(phys_stroke) else None
                            move_type = 'A' if next_cmd and next_cmd[0] == 'arc' else 'L'
                            self.add_instruction(f"{move_type} P[{self.create_point(cmd[1], cmd[2], z_draw)}] {draw_spd} {blend} Offset,PR[{z_pr}]")

                        elif cmd[0] == 'arc':
                            pm_id = self.create_point(cmd[1], cmd[2], z_draw)
                            pe_id = self.create_point(cmd[3], cmd[4], z_draw)
                            self.add_instruction(f"A P[{pm_id}] {draw_spd} CNT100 Offset,PR[{z_pr}]")
                            self.add_instruction(f"A P[{pe_id}] {draw_spd} {blend} Offset,PR[{z_pr}]")

                        elif cmd[0] == 'circle':
                            cx, cy, rx, ry = cmd[1], cmd[2], cmd[3], cmd[4]

                            # Start at the top, go clockwise in four circular moves
                            p_top = self.create_point(cx, cy + ry, z_draw)
                            p_tr = self.create_point(cx + rx * 0.707, cy + ry * 0.707, z_draw)
                            p_r = self.create_point(cx + rx, cy, z_draw)
                            p_br = self.create_point(cx + rx * 0.707, cy - ry * 0.707, z_draw)
                            p_b = self.create_point(cx, cy - ry, z_draw)
                            p_bl = self.create_point(cx - rx * 0.707, cy - ry * 0.707, z_draw)
                            p_l = self.create_point(cx - rx, cy, z_draw)
                            p_tl = self.create_point(cx - rx * 0.707, cy + ry * 0.707, z_draw)

                            self.add_instruction(f"C P[{p_tr}] P[{p_r}] {draw_spd} CNT100 Offset,PR[{z_pr}]")
                            self.add_instruction(f"C P[{p_br}] P[{p_b}] {draw_spd} CNT100 Offset,PR[{z_pr}]")
                            self.add_instruction(f"C P[{p_bl}] P[{p_l}] {draw_spd} CNT100 Offset,PR[{z_pr}]")
                            self.add_instruction(f"C P[{p_tl}] P[{p_top}] {draw_spd} {blend} Offset,PR[{z_pr}]")

                    last = phys_stroke[-1]
                    if last[0] in ('start', 'line'): ex, ey = last[1], last[2]
                    elif last[0] == 'arc': ex, ey = last[3], last[4]
                    elif last[0] == 'circle': ex, ey = last[1], last[2] + last[4]
                    self.add_instruction(f"L P[{self.create_point(ex, ey, z_clear)}] {transit_spd} FINE Offset,PR[{z_pr}]")

                current_x += actual_cw * letter_w + space_char
            current_y -= letter_h + space_line

        return generated_strokes

    def _get_turn_angle(self, p1, p2, p3):
        v1 = (p1[0] - p2[0], p1[1] - p2[1])
        v2 = (p3[0] - p2[0], p3[1] - p2[1])
        dot = v1[0] * v2[0] + v1[1] * v2[1]
        mag1 = math.hypot(v1[0], v1[1])
        mag2 = math.hypot(v2[0], v2[1])
        if mag1 == 0 or mag2 == 0: return 0
        val = max(-1.0, min(1.0, dot / (mag1 * mag2)))
        return abs(180.0 - math.degrees(math.acos(val)))

    def add_shape_paths(self, shapes_data, z_draw, z_clear, draw_spd, transit_spd, plunge_spd, z_pr, plunge_fast_gap):
        """Emits moves for sketch shapes (freehand, line, circle, arc) and returns them simplified."""
        self.add_instruction("! Sketch Shapes")
        optimized = []

        for shape in shapes_data:
            s_type, s_id, is_selected = shape['type'], shape['id'], shape.get('selected', False)

            if s_type == 'freehand':
                opt = rdp(shape['points'], shape.get('epsilon', 1.0))
                if len(opt) >= 2:
                    optimized.append({'id': s_id, 'type': 'freehand', 'selected': is_selected, 'points': opt})
                    self._add_freehand_instructions(opt, z_draw, z_clear, draw_spd, transit_spd, plunge_spd, z_pr, plunge_fast_gap)
            elif s_type == 'line':
                p1, p2 = shape['p1'], shape['p2']
                optimized.append({'id': s_id, 'type': 'line', 'selected': is_selected, 'p1': p1, 'p2': p2})
                self._add_freehand_instructions([p1, p2], z_draw, z_clear, draw_spd, transit_spd, plunge_spd, z_pr, plunge_fast_gap)
            elif s_type == 'circle':
                c, r = shape['center'], shape['radius']
                if r > 0:
                    optimized.append({'id': s_id, 'type': 'circle', 'selected': is_selected, 'center': c, 'radius': r})
                    self._add_circle_instructions(c, r, z_draw, z_clear, draw_spd, transit_spd, plunge_spd, z_pr, plunge_fast_gap)
            elif s_type == 'arc':
                p1, p2, pmid = shape['p1'], shape['p2'], shape['pmid']
                if p1 and p2 and pmid:
                    optimized.append({'id': s_id, 'type': 'arc', 'selected': is_selected, 'p1': p1, 'p2': p2, 'pmid': pmid})
                    self._add_arc_instructions(p1, pmid, p2, z_draw, z_clear, draw_spd, transit_spd, plunge_spd, z_pr, plunge_fast_gap)

        return optimized

    def _add_freehand_instructions(self, stroke, z_draw, z_clear, draw_spd, transit_spd, plunge_spd, z_pr, plunge_fast_gap):
        if not stroke: return
        self.add_instruction(f"J P[{self.create_point(*stroke[0], z_clear)}] 30% FINE Offset,PR[{z_pr}]")
        self.add_instruction(f"L P[{self.create_point(*stroke[0], z_draw + plunge_fast_gap)}] {transit_spd} FINE Offset,PR[{z_pr}]")
        self.add_instruction(f"L P[{self.create_point(*stroke[0], z_draw)}] {plunge_spd} FINE Offset,PR[{z_pr}]")

        for i in range(1, len(stroke)):
            blend = "FINE" if i == len(stroke) - 1 or self._get_turn_angle(stroke[i - 1], stroke[i], stroke[i + 1]) > 65.0 else "CNT100"
            self.add_instruction(f"L P[{self.create_point(*stroke[i], z_draw)}] {draw_spd} {blend} Offset,PR[{z_pr}]")

        self.add_instruction(f"L P[{self.create_point(*stroke[-1], z_clear)}] {transit_spd} FINE Offset,PR[{z_pr}]")

    def _add_circle_instructions(self, center, radius, z_draw, z_clear, draw_spd, transit_spd, plunge_spd, z_pr, plunge_fast_gap):
        p_start, p_mid1 = (center[0] + radius, center[1]), (center[0], center[1] + radius)
        p_end1, p_mid2 = (center[0] - radius, center[1]), (center[0], center[1] - radius)

        self.add_instruction(f"J P[{self.create_point(*p_start, z_clear)}] 30% FINE Offset,PR[{z_pr}]")
        self.add_instruction(f"L P[{self.create_point(*p_start, z_draw + plunge_fast_gap)}] {transit_spd} FINE Offset,PR[{z_pr}]")
        self.add_instruction(f"L P[{self.create_point(*p_start, z_draw)}] {plunge_spd} FINE Offset,PR[{z_pr}]")

        self.add_instruction(f"C P[{self.create_point(*p_mid1, z_draw)}] P[{self.create_point(*p_end1, z_draw)}] {draw_spd} CNT100 Offset,PR[{z_pr}]")
        self.add_instruction(f"C P[{self.create_point(*p_mid2, z_draw)}] P[{self.create_point(*p_start, z_draw)}] {draw_spd} FINE Offset,PR[{z_pr}]")

        self.add_instruction(f"L P[{self.create_point(*p_start, z_clear)}] {transit_spd} FINE Offset,PR[{z_pr}]")

    def _add_arc_instructions(self, p1, p_mid, p2, z_draw, z_clear, draw_spd, transit_spd, plunge_spd, z_pr, plunge_fast_gap):
        self.add_instruction(f"J P[{self.create_point(*p1, z_clear)}] 30% FINE Offset,PR[{z_pr}]")
        self.add_instruction(f"L P[{self.create_point(*p1, z_draw + plunge_fast_gap)}] {transit_spd} FINE Offset,PR[{z_pr}]")
        self.add_instruction(f"A P[{self.create_point(*p1, z_draw)}] {plunge_spd} FINE Offset,PR[{z_pr}]")
        self.add_instruction(f"A P[{self.create_point(*p_mid, z_draw)}] {draw_spd} CNT100 Offset,PR[{z_pr}]")
        self.add_instruction(f"A P[{self.create_point(*p2, z_draw)}] {draw_spd} FINE Offset,PR[{z_pr}]")
        self.add_instruction(f"L P[{self.create_point(*p2, z_clear)}] {transit_spd} FINE Offset,PR[{z_pr}]")

    def end_program(self, start_x, start_y, z_clear, z_pr):
        """Retreats to 100 mm above the clear height over (start_x, start_y)."""
        self.add_instruction("! Retreat")
        self.add_instruction(f"J P[{self.create_point(start_x, start_y, z_clear + 100.0)}] 30% FINE Offset,PR[{z_pr}]")

    def build_file(self, program_name):
        """Returns the complete .ls file text (/PROG, /ATTR, /MN, /POS, /END)."""
        now = datetime.datetime.now()
        ds, ts = now.strftime("%d-%m-%y"), now.strftime("%H:%M:%S")
        mn, pos = "\n".join(self.lines), "\n".join(self.positions)

        return (
            f"/PROG  {program_name}\n"
            f"/ATTR\n"
            f"OWNER\t\t= MNEDITOR;\n"
            f"COMMENT\t\t= \"                \";\n"
            f"PROG_SIZE\t= 0;\n"
            f"CREATE\t\t= DATE {ds}  TIME {ts};\n"
            f"MODIFIED\t= DATE {ds}  TIME {ts};\n"
            f"FILE_NAME\t= ;\n"
            f"VERSION\t\t= 0;\n"
            f"LINE_COUNT\t= {len(self.lines)};\n"
            f"MEMORY_SIZE\t= 0;\n"
            f"PROTECT\t\t= READ_WRITE;\n"
            f"TCD:  STACK_SIZE\t= 0,\n"
            f"      TASK_PRIORITY\t= 50,\n"
            f"      TIME_SLICE\t= 0,\n"
            f"      BUSY_LAMP_OFF\t= 0,\n"
            f"      ABORT_REQUEST\t= 0,\n"
            f"      PAUSE_REQUEST\t= 0;\n"
            f"DEFAULT_GROUP\t= 1,*,*,*,*;\n"
            f"CONTROL_CODE\t= 00000000 00000000;\n"
            f"LOCAL_REGISTERS\t= 0,0,0;\n"
            f"/MN\n"
            f"{mn}\n"
            f"/POS\n"
            f"{pos}\n"
            f"/END\n"
        )
