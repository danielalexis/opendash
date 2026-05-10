# OpenDash

OpenDash is a high-performance, physics-based instrument cluster emulator built with C++ and Qt Quick (QML) 6.8.0. It features a fully responsive UI, an integrated vehicle dynamics simulator, manual and automatic transmission support, and multiple visual themes.

## Features
- **Realistic Physics Simulation:** Simulates acceleration, braking, aerodynamic drag, torque converter slip, and fuel consumption.
- **Transmission System:** Supports Automatic (PRND) and Manual (M1-M6) gearboxes with rev-limiter simulation and engine braking.
- **Interactive UI:** Smooth, glowing dials with a startup ignition sweep sequence.
- **Dynamic Themes:** Switch between Classic, Sport, and Eco modes on the fly.
- **Night Mode:** Toggle headlights to automatically dim the dashboard.

## Requirements
- Windows 10/11
- PowerShell
- Python 3 (required for `aqtinstall` to automatically download Qt and MinGW)

## Setup & Build

The project includes an automated PowerShell script that will handle downloading the correct versions of Qt and MinGW, configuring CMake, building the project, and deploying the necessary DLLs.

1. Clone the repository.
2. Open PowerShell and navigate to the project directory.
3. Run the setup script:
   ```powershell
   ./setup_and_build.ps1
   ```

## Running the Application

Once built, you can run the application directly from the `build` folder:

```powershell
./build/appOpenDash.exe
```

## Controls

### Driving
- **`W`**: Gas Pedal
- **`S`**: Brake Pedal
- **`P`** or **`Space`**: Toggle Parking Brake
- **`A` / `D`**: Left / Right Turn Signals

### Transmission
- **`M`**: Toggle Manual/Automatic Mode
- **`E`**: Shift Up (Manual Mode) or cycle D -> N -> R -> P (Auto Mode)
- **`Q`**: Shift Down (Manual Mode) or cycle P -> R -> N -> D (Auto Mode)

### Dashboard Functions
- **`L`**: Toggle Headlights (Enables Night Mode)
- **`H`**: Toggle High Beams (Requires Headlights to be on)
- **`I`**: Trigger Ignition Sweep Animation
- **`1`, `2`, `3`**: Switch Theme (Classic, Sport, Eco)
- **`V`**: Toggle static "Viewer Mode" overlay
