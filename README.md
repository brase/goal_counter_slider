# GoalCounter

OpenSCAD workspace for a foosball goal counter slider.

## Structure

```text
.
|- .vscode/
|  |- extensions.json
|  |- render-openscad.ps1
|  `- tasks.json
|- build/
|  `- .gitkeep
`- src/
   |- lib/
   |  `- goal_counter.scad
   |- main.scad
   `- parameters.scad
```

## Getting started

1. Install OpenSCAD for Windows if it is not already installed.
2. Open `src/main.scad` in VS Code.
3. Tweak values in `src/parameters.scad` to adjust the slider fit and viewing window.
4. Use the VS Code build task to export geometry:
   - `Terminal: Run Build Task` -> `Render STL`
   - `Tasks: Run Task` -> `Render 3MF`

The task helper checks these common Windows locations before failing:

- `openscad` on `PATH`
- `C:\Program Files\OpenSCAD\openscad.exe`
- `C:\Program Files\OpenSCAD (Nightly)\openscad.exe`
- `C:\Users\<you>\AppData\Local\Programs\OpenSCAD\openscad.exe`

## Notes

- `src/main.scad` is the main entrypoint for rendering.
- `src/lib/goal_counter.scad` contains the reusable slider and preview modules.
- `build/` is reserved for generated exports and is ignored by Git.
- The current model assumes `1 mm` total lateral clearance over a rectangular `25 x 15 mm` profile and an exact `15 mm` internal height between lower lip and upper side rails.
- The number window is currently set to `28 x 16 mm`.
- The lower retaining rails are currently set to `3 mm` width.
- The outer shell uses light rounding with `1.2 mm` side radius and `1.0 mm` top-edge radius for a softer feel.
- The slider now rides only on two inner side rails of `1 mm` width, with an exact `15 mm` gap at the rails and `0.5 mm` additional clearance in the center above the numbers.
- The STL export contains only the slider; the profile preview is shown only in OpenSCAD preview mode.
