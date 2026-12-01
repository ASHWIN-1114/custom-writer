from fanuc_writer import FanucProgramGenerator, rdp

SETTINGS = dict(z_draw=0.0, z_clear=30.0, draw_spd="250mm/sec", transit_spd="500mm/sec",
                plunge_spd="50mm/sec", z_pr=10, plunge_fast_gap=0.3)


def make_program(message="Hi", shapes=(), align="left"):
    """Builds a program the same way the app does in update_preview()."""
    gen = FanucProgramGenerator(uframe=8, utool=9)
    gen.begin_program(z_pr=10, z_r=10, z_clear=30.0, transit_spd="500mm/sec", paper_w=250.0, paper_h=200.0)
    strokes = gen.add_text_path(message=message, start_x=20.0, start_y=180.0, letter_w=12.0, letter_h=20.0,
                                space_char=4.0, space_line=12.0, align=align, **SETTINGS)
    optimized = gen.add_shape_paths(list(shapes), **SETTINGS)
    gen.end_program(start_x=20.0, start_y=180.0, z_clear=30.0, z_pr=10)
    return gen, strokes, optimized


def body(gen):
    return [line.split(":", 1)[1].strip() for line in gen.lines]


def test_file_has_required_sections():
    gen, _, _ = make_program()
    content = gen.build_file("TEST")
    assert content.startswith("/PROG  TEST\n")
    for section in ("/ATTR", "/MN", "/POS", "/END"):
        assert section in content
    assert f"LINE_COUNT\t= {gen.line_id};" in content


def test_every_instruction_ends_with_semicolon():
    gen, _, _ = make_program("Hello World 123?")
    assert all(line.endswith(" ;") for line in gen.lines)


def test_program_starts_with_frames_and_outline_pause():
    gen, _, _ = make_program()
    lines = body(gen)
    assert lines[0] == "UFRAME_NUM=8 ;"
    assert lines[1] == "UTOOL_NUM=9 ;"
    assert lines.index("PAUSE ;") < lines.index("! Text Block ;")
    assert lines[-2] == "! Retreat ;"


def test_point_ids_match_positions():
    gen, _, _ = make_program("Hello World")
    assert gen.point_id == len(gen.positions)


def test_unknown_character_falls_back_to_question_mark():
    _, a, _ = make_program("#")
    _, b, _ = make_program("?")
    assert a == b


def test_round_letters_use_circular_moves():
    gen, _, _ = make_program("O")
    assert sum(line.startswith("C P[") for line in body(gen)) == 4


def test_center_alignment_shifts_shorter_line():
    _, left, _ = make_program("WWW\nI", align="left")
    _, center, _ = make_program("WWW\nI", align="center")
    assert center[-1][0][1] > left[-1][0][1]


def test_rdp_removes_collinear_points():
    pts = [(0, 0), (1, 0.01), (2, 0), (3, 0.01), (4, 0)]
    assert rdp(pts, 1.0) == [(0, 0), (4, 0)]
    assert rdp(pts, 0.001) == pts


def test_shapes_are_converted():
    shapes = [
        {'type': 'freehand', 'id': 'f', 'points': [(0, 0), (5, 0.1), (10, 0)], 'epsilon': 1.0},
        {'type': 'line', 'id': 'l', 'p1': (0, 0), 'p2': (10, 10)},
        {'type': 'circle', 'id': 'c', 'center': (50, 50), 'radius': 10},
        {'type': 'circle', 'id': 'zero', 'center': (50, 50), 'radius': 0},
        {'type': 'arc', 'id': 'a', 'p1': (0, 0), 'p2': (20, 0), 'pmid': (10, 10)},
    ]
    gen, _, optimized = make_program("", shapes)
    assert [s['id'] for s in optimized] == ['f', 'l', 'c', 'a']
    assert optimized[0]['points'] == [(0, 0), (10, 0)]
    assert "! Sketch Shapes ;" in body(gen)
