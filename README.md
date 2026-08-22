# Status Viewer

Status Viewer is a lightweight quality-of-life mod for Project Zomboid Build 42.

I originally created this mod because I wanted a simple way to monitor my character's internal status without repeatedly opening the Health or Info panels while playing.

The goal is to provide useful information through a clean, movable interface without changing the game's balance or mechanics.

Status Viewer has now evolved to include real-time progress bars, visual themes, configurable hotkeys, and persistent window positioning while remaining lightweight and performance friendly.

This is my first public Project Zomboid mod, so feedback, suggestions, and bug reports are greatly appreciated.


## Features

- Lightweight and performance friendly
- Real-time player status display
- Progress bars for displayed statistics
- Draggable window
- Automatic panel resizing
- Three visual themes:
  - Default
  - Green
  - Red
- Theme cycling through the configured hotkey
- Configurable Status Viewer hotkey
- Persistent window position
- Window position is remembered between game sessions

### Currently Supported Statistics

- Thirst
- Hunger
- Fatigue
- Endurance
- Panic
- Sickness


## Installation

1. Download the latest release.
2. Extract the `StatusViewer` folder into:

   `C:\Users\<Your Username>\Zomboid\Mods`

3. Launch Project Zomboid.
4. Enable **Status Viewer** from the Mods menu.
5. Load or create a save.
6. Use the configured **Status Viewer** hotkey to toggle the panel.

The default hotkey is **F7**.

The hotkey can be changed through the Project Zomboid **Mod Options** menu.


## Theme System

Status Viewer currently includes three visual themes:

- **Default**
- **Green**
- **Red**

The configured Status Viewer hotkey cycles through the available themes when opening the panel.

The theme cycle is:

`Default → Hidden → Green → Hidden → Red → Hidden → Default`

The panel can therefore be displayed only when needed while also allowing the player to cycle through the available themes.


## Requirements

- Project Zomboid Build 42
- Tested on Build 42.10
- No additional mods are required


## Roadmap

### Completed

- [x] Real-time status display
- [x] Draggable window
- [x] Automatic panel resizing
- [x] Progress bars
- [x] Color themes
- [x] Configurable hotkeys
- [x] Persistent window position saving

### Planned

- [ ] Additional player statistics
- [ ] Further UI customization
- [ ] Additional quality-of-life features

Suggestions from the community are always welcome.


## Changelog

### v0.3.0

- Added persistent window position saving
- Status Viewer position is remembered between game sessions
- Added configurable hotkey through Project Zomboid Mod Options
- Improved theme system
- Added Default, Green, and Red themes
- Added progress bars for player statistics


### v0.2.1

- Added color themes
- Added Default, Green, and Red visual themes


### v0.2.0

- Added progress bars
- Improved status display
- Updated UI layout


### v0.1.0

- Initial public release
- Real-time player status display
- Draggable status window
- Automatic panel resizing
- Supported Thirst, Hunger, Fatigue, Endurance, Panic, and Sickness


## Credits

Huge thanks to **The Indie Stone** for creating Project Zomboid and supporting the modding community.

Thanks to everyone who tests the mod and provides feedback. Every report and suggestion helps improve future updates.


## Feedback & Bug Reports

If you encounter a bug, have a suggestion, or would like to request a feature, please leave a comment on the Nexus Mods page or open an issue on GitHub.

Every report and suggestion helps improve future updates.

---

**Status Viewer v0.3.0**

Made for Project Zomboid Build 42.20