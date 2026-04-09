# GoalCounter

Minimal OpenSCAD starter workspace for modeling and export.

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
3. Tweak values in `src/parameters.scad` to change the starter model.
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
- `src/lib/goal_counter.scad` contains the reusable model module.
- `build/` is reserved for generated exports and is ignored by Git.