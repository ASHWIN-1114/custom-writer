# Changelog

## [1.0.0] – 2026-12-01

First public release.

### Added
- Multiple independent text blocks, each with its own position, size, spacing and alignment
- Sketch tools: Select/move, Pen (freehand), Line, Arc, Circle, Erase, Undo
- Endpoint snapping while drawing (6 mm)
- Freehand smoothing with the Ramer–Douglas–Peucker algorithm, adjustable per stroke
- Vector font with digits and circular `A`/`C` moves for round letters
- Fast approach to 0.3 mm above the sheet, then a slow plunge
- Blue preview mode
- Tests, PyInstaller build script, and GitHub Actions CI and release workflow
- Documentation: user guide, robot setup, architecture

### Fixed
- The save button showed "GENERATE _SAVE PROGRAM" (Qt read `&` as a shortcut marker)
- The window icon is now loaded from `assets/` next to the program, so it also works in the packaged .exe

## [0.1.0] – 2026-07

Early prototype: a single text message with a line-segment font and the safety outline trace.
