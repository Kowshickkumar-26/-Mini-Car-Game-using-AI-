# Toyota GR GT - Hyper Racing 3D

A browser-based 3D racing demo built with Three.js, featuring a Toyota GR GT model, dynamic day/sunset/night environments, an interactive HUD, minimap, particle effects, and procedural audio.

## Project Files

- `index.html` - main game page and full JavaScript code for rendering, physics, UI, and game flow.
- `racetrack.glb` - 3D scene asset for the racing track.
- `toyota_gr_gt.glb` - 3D car model asset.
- `run-game.bat` - Windows launcher script that starts the local server.
- `serve.ps1` - PowerShell static file server used by the launcher.
- `.git/` - repository metadata directory.

## Requirements

- Windows PC (recommended) for easy use of the provided `run-game.bat` and `serve.ps1` launcher.
- Modern browser with WebGL support.
- Local HTTP server to load GLB assets correctly.

## How to Run

### Option 1: Use the provided launcher (recommended)

1. Open `D:\AI car game` in File Explorer.
2. Double-click `run-game.bat`.
3. The launcher starts the PowerShell server and opens the game at `http://localhost:3000`.

### Option 2: Run the PowerShell server directly

1. Open PowerShell.
2. Navigate to the project folder:
   ```powershell
   cd "D:\AI car game"
   ```
3. Run:
   ```powershell
   .\serve.ps1
   ```
4. Open the printed URL in your browser.

### Option 3: Use a different local web server

If you prefer not to use PowerShell, serve the project root with any static HTTP server and open `index.html` through that server.

## Controls

- `W` / `ArrowUp` - Accelerate
- `S` / `ArrowDown` - Brake / Reverse
- `A` / `ArrowLeft` - Steer left
- `D` / `ArrowRight` - Steer right
- `SPACE` - Handbrake / drift
- `R` - Reset car
- `C` - Cycle camera views
- `SOUND` button - Toggle procedural audio on/off

## Gameplay

- Click `BOOT ENGINE` to load into the game.
- The HUD displays lap progress, current time, best lap, speed, gear, RPM, and a minimap.
- There are three environment presets: `DAY`, `SUNSET`, and `NIGHT`.
- The game uses raycasting to align the car with the track, and supports drift particle effects and skid marks.

## Notes

- The game uses CDN-hosted Three.js (r128) and GLTFLoader.
- The project is designed to run locally from a web server; opening `index.html` directly from the filesystem may fail to load `.glb` assets.
- No additional `npm` installation is required for this project to run.

## Troubleshooting

- If the browser does not open automatically, open `http://localhost:3000` manually.
- If assets do not load, make sure the `racetrack.glb` and `toyota_gr_gt.glb` files are present in the same folder as `index.html`.
- If running on macOS or Linux, use an alternative static server such as Python's `http.server` or `live-server`.
