---
title: Smart Emergency Evacuation System
description: AI-powered pathfinding simulator for intelligent emergency evacuation using multiple algorithms
---

<div align="center">

# Smart Emergency Evacuation System

**An AI-powered multi-agent pathfinding simulator for dynamic emergency evacuation**

AI-based system that uses advanced search algorithms to guide agents through buildings during emergencies, with real-time fire spread and intelligent replanning.

</div>

---

## Team

| Name | ID |
|------|-----|
| Daanial Tejani | 24K-0671 |
| Bazil Uddin Khan | 24K-0559 |
| Abdul Mannan | 23K-0829 |

**Course:** AI | **Instructor:** Riaz Ahmed

---

## Technical Skills

<table>
  <tr>
    <td align="center" width="50%">
      <div style="background-color: #3498db; padding: 20px; border-radius: 10px;">
        <h3 style="color: white; margin: 0;">Algorithms</h3>
        <p style="color: white;">A* Search | BFS | Dijkstra | Greedy Best-First</p>
      </div>
    </td>
    <td align="center" width="50%">
      <div style="background-color: #2ecc71; padding: 20px; border-radius: 10px;">
        <h3 style="color: white; margin: 0;">Heuristics</h3>
        <p style="color: white;">Manhattan | Euclidean | Diagonal</p>
      </div>
    </td>
  </tr>
  <tr>
    <td align="center" width="50%">
      <div style="background-color: #e74c3c; padding: 20px; border-radius: 10px;">
        <h3 style="color: white; margin: 0;">Simulation</h3>
        <p style="color: white;">Multi-Agent | Dynamic Fire Spread | Real-time Replanning</p>
      </div>
    </td>
    <td align="center" width="50%">
      <div style="background-color: #f39c12; padding: 20px; border-radius: 10px;">
        <h3 style="color: white; margin: 0;">Technologies</h3>
        <p style="color: white;">Python 3.12 | Pygame | NumPy | Matplotlib</p>
      </div>
    </td>
  </tr>
  <tr>
    <td align="center" width="50%">
      <div style="background-color: #9b59b6; padding: 20px; border-radius: 10px;">
        <h3 style="color: white; margin: 0;">Data Processing</h3>
        <p style="color: white;">JSON Map Loading | Performance Metrics | Data Visualization</p>
      </div>
    </td>
    <td align="center" width="50%">
      <div style="background-color: #1abc9c; padding: 20px; border-radius: 10px;">
        <h3 style="color: white; margin: 0;">Graphics</h3>
        <p style="color: white;">Procedural Sprites | Real-time Animation | Interactive UI</p>
      </div>
    </td>
  </tr>
</table>

## Overview

Traditional evacuation systems are static and fail to adapt to real-time hazards like spreading fire or blocked exits. This project simulates how AI pathfinding algorithms can guide multiple agents through a building during an emergency, dynamically replanning routes when hazards change.

The simulator:

- Uses 4 search algorithms (A*, BFS, Dijkstra, Greedy Best-First) to find escape routes
- Spreads fire dynamically using a cellular automaton — agents must replan as hazards grow
- Visualizes the search heuristic as a color-coded grid overlay (click any agent to see)
- Compares algorithm performance across maps with hard metrics (nodes explored, survival rate, runtime)

## Features

- **4 algorithms** with three heuristic options each for A* and Greedy (Manhattan, Euclidean, Diagonal)
- **3 building maps** of varying complexity (Small Office, Medium Building, Large Complex)
- **Multi-agent simulation** — up to 9 agents evacuating simultaneously
- **Dynamic fire spread** via cellular automaton
- **Real-time replanning** when fire blocks an agent's route
- **Sprite-based graphics** — procedural sprites, no external asset files
- **Smooth animation** with speed-aware interpolation
- **Playback controls** — pause, step, speed (0.5x to 4x), restart
- **Heuristic overlay** — click any agent to see its h-value heatmap with numbers per cell
- **Per-agent colored trails** showing exactly where each agent has been
- **Side panel** with live status (steps taken, replans, path remaining) per agent
- **Event log** tracking replans, fire spread, evacuations, deaths
- **Benchmark report** comparing all algorithms across all maps with text output

## Requirements

- Windows 10 or 11
- **Python 3.12** (Python 3.13 may work; Python 3.14 has pygame build issues)
- ~200 MB free disk space
- Internet connection for first-time setup (to install Python packages)

## Installation

### Quick Setup (Recommended)

Double-click **`setup.bat`**. It will:
1. Verify Python 3.12 is installed
2. Upgrade pip
3. Install required packages (pygame-ce, numpy, matplotlib)

### Manual Setup

If you prefer the command line:

```powershell
py -3.12 -m pip install --upgrade pip
py -3.12 -m pip install -r requirements.txt
```

### Installing Python 3.12

If Python 3.12 is not installed, get it via winget:

```powershell
winget install Python.Python.3.12
```

Or download from [python.org](https://www.python.org/downloads/release/python-3120/).

## How to Run

### Interactive Simulator

Double-click **`run.bat`** — OR — run:

From the repository root, first change into `AI_Project`:

```powershell
cd AI_Project
```

Then run:

```powershell
py -3.12 game.py
```

Note: `py -3.12` only works after Python 3.12 is installed. If it is missing, install it first with `winget install Python.Python.3.12`.

Flow:
1. Choose a map from the main menu (Small Office / Medium Building / Large Complex)
2. Choose an algorithm (A* / BFS / Dijkstra / Greedy)
3. For A* and Greedy, choose a heuristic (Manhattan / Euclidean / Diagonal)
4. Run the simulation — starts paused, use playback controls

### Benchmark Report

Double-click **`benchmark.bat`** — OR — run:

```powershell
py -3.12 benchmarks/compare_algorithms.py
```

This runs all algorithms × all maps × all heuristics (24 simulations total, ~30 seconds) and writes a formatted text report to `benchmark_results.txt`.

### Command Line (Headless)

For scripting or quick single runs:

```powershell
py -3.12 main.py maps/large_complex.json astar
py -3.12 main.py maps/medium_building.json bfs
```

## Controls

| Action | Keyboard | Mouse |
|--------|----------|-------|
| Play / Pause | SPACE | Play / Pause button |
| Single step (when paused) | Right Arrow | Step > button |
| Restart current run | R | Restart button |
| Back to main menu | ESC | < Menu button |
| Change playback speed | — | 0.5x / 1x / 2x / 4x |
| Preview heuristic for an agent | — | Hover over the agent |
| Pin heuristic view to an agent | — | Click the agent |
| Unpin | — | Click pinned agent again, or click empty grid |

## Algorithms

| Algorithm | Type | Description |
|-----------|------|-------------|
| **A*** | Informed | Combines path cost + heuristic. Optimal with admissible heuristic. Best for grid pathfinding. |
| **BFS** | Uninformed | Explores breadth-first. Optimal for unit-cost graphs but explores many nodes. |
| **Dijkstra** | Uninformed | Like BFS for unit-cost grids; designed for weighted graphs. |
| **Greedy Best-First** | Informed | Uses only the heuristic, ignores cost so far. Fast but not optimal. |

## Heuristics

Available for A* and Greedy Best-First:

| Heuristic | Formula | Best Suited For |
|-----------|---------|-----------------|
| Manhattan | \|dx\| + \|dy\| | 4-connected grids (default, recommended) |
| Euclidean | sqrt(dx^2 + dy^2) | Any-angle movement |
| Diagonal | max(\|dx\|, \|dy\|) | 8-connected grids |

## Maps

| Map | Grid | Agents | Exits | Fire Sources |
|-----|------|--------|-------|--------------|
| Small Office | 15 x 9 | 3 | 1 | 1 |
| Medium Building | 20 x 12 | 5 | 2 | 1 |
| Large Complex | 30 x 20 | 9 | 2 | 2 |

## File Structure

```
AI_Project/
├── game.py                     Interactive entry point
├── main.py                     CLI / headless entry point
├── config.py                   Window + simulation settings
├── requirements.txt            Python dependencies
├── setup.bat                   Install script
├── run.bat                     Launch script
├── benchmark.bat               Benchmark script
├── README.md                   This file
├── algorithms/                 Pathfinding algorithms
│   ├── base.py
│   ├── a_star.py
│   ├── bfs.py
│   ├── dijkstra.py
│   ├── greedy.py
│   └── heuristics.py
├── environment/                Grid, agents, fire
│   ├── cell.py
│   ├── grid.py
│   ├── agent.py
│   ├── fire.py
│   ├── environment.py
│   └── map_loader.py
├── states/                     Game state machine
│   ├── menu_state.py
│   ├── algo_state.py
│   └── simulation_state.py
├── ui/                         Rendering and widgets
│   ├── renderer.py
│   ├── sprites.py
│   ├── button.py
│   ├── colors.py
│   └── dashboard.py
├── metrics/                    Per-run metrics logger
│   └── logger.py
├── maps/                       Building floor plans (JSON)
│   ├── small_office.json
│   ├── medium_building.json
│   └── large_complex.json
└── benchmarks/                 Comparison script
    └── compare_algorithms.py
```

## Map JSON Format

Each map is a JSON file with this structure:

```json
{
  "name": "Small Office",
  "width": 15,
  "height": 9,
  "grid": [
    "###############",
    "#.....#.......#",
    "#.....#...F...#",
    "..."
  ],
  "agents": [{ "id": "A1", "x": 2, "y": 2 }],
  "fire_sources": [{ "x": 10, "y": 4 }],
  "exits": [{ "x": 14, "y": 5 }]
}
```

Cell symbols:
- `#` Wall
- `.` Floor
- `D` Door
- `E` Exit
- `F` Fire

## Demo Tips for Viva

- Start with the **Small Office** map and **A* (Manhattan)** for a clean introductory demo.
- Switch to **Large Complex** to show coordination across rooms with multiple agents and fires.
- **Click any agent** to display heuristic values as a heatmap — useful for explaining why A* explores fewer cells than BFS.
- Use the **Step >** button to walk through ticks one at a time when explaining decision-making.
- Compare **A* (Manhattan)** vs **A* (Euclidean)** on the same map — the heuristic landscape looks visibly different.
- Run `benchmark.bat` ahead of time to generate `benchmark_results.txt` — open it as hard-numbers comparison.
- Trails persist after agents evacuate — point at different colored trails to show "this is the route A1 took."

## Technical Details

- **Pathfinding**: Standard implementations of A*, BFS, Dijkstra, Greedy Best-First operating on a 4-connected grid.
- **Heuristics**: All implemented in `algorithms/heuristics.py` and pluggable into A* / Greedy.
- **Fire spread**: Cellular automaton — every N ticks, each fire cell has a probability of igniting neighboring floor cells.
- **Replanning**: Triggered when (a) an agent's next planned cell is blocked, or (b) fire spreads onto an agent's remaining path.
- **Visual interpolation**: Agents smoothly lerp between cells; lerp speed scales with playback speed.
- **Sprite generation**: All sprites (walls, doors, fire, agents) are drawn procedurally with pygame primitives at startup.

## Dependencies

- `pygame-ce` 2.5+ — graphics and event handling (Community Edition, drop-in for pygame)
- `numpy` 1.24+ — math utilities
- `matplotlib` 3.7+ — optional chart generation (currently unused in this version)

## License

Built for academic purposes as an AI course project.
