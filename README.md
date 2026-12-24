# Memory Match

https://github.com/user-attachments/assets/5fde8e67-6b32-4826-ae50-cc078c131a68

[Watch the 8 second promo](promo/promo.mp4)

A tiny memory game for iOS and Android, built with [Solar2D](https://solar2d.com/) (formerly Corona SDK).

Nine objects are hidden under a grid of boxes. Watch where they are before the boxes cascade over them, then tap the boxes to reveal what is held within. Avoid the empty boxes: three wrong reveals and you lose. Find all nine objects to clear the board and build a streak. Double-tap to restart.

## Screenshots

| Covered board | Mid-game |
| --- | --- |
| ![Covered board](screen01_memory_match.PNG) | ![Mid-game](screen02_memory_match.PNG) |

## Run it in the simulator

1. Install Solar2D (free) from <https://solar2d.com/>.
2. Open the Solar2D Simulator and choose **Open Project...**.
3. Select this folder's `main.lua`. The game runs immediately.

## Build for a device

- **Android:** in the Simulator, **File → Build → Android**. The project requests no permissions.
- **iOS:** **File → Build → iOS** with Xcode installed. App icons live in `Images.xcassets`, the launch screen in `LaunchScreen.storyboardc`.

## Project layout

- `main.lua` — the whole game: board, objects, chances, streaks
- `config.lua`, `build.settings` — Solar2D project configuration
- `box.png` — the covering boxes; `square.png`, `circle.png`, `triangle.png` — the hidden objects
- `Icon-*dpi.png` — Android launcher icons
- `Images.xcassets/` — iOS app icons
- `high_res_icon_memoryMatch.png`, `feature_grapic_memoryMatch.png` — Google Play listing artwork
- `screen01_memory_match.PNG`, `screen02_memory_match.PNG` — store screenshots

## Code architecture

```mermaid
flowchart TD
    Start["Solar2D runs main.lua"] --> Board["Create hidden objects and cover the board row by row"]
    Images["Box and shape images"] --> Board
    Board --> Tap["Tap a covered cell"]
    Tap --> Reveal["Reveal a shape or count a miss"]
    Reveal --> HUD["Update remaining chances and streak"]
    Reveal --> Result["All shapes found or three misses ends the round"]
    Restart["Double-tap restart"] --> Board
```

## Local setup

```mermaid
flowchart TD
    Repo["Clone this repository"] --> Sim["Open main.lua in the Solar2D Simulator"]
    Sim --> Run["Play in the simulator"]
    Sim --> Build["Optional: use File > Build"]
    Settings["config.lua and build.settings"] --> Build
    Build --> Mobile["Android or iOS build"]
```
