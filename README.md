# Pong (LÖVE 2D) – Ultimate Enhanced Edition

A modern, feature-rich implementation of the classic Pong game with advanced animations, dynamic speed controls, and visual effects.

## 🎮 What's New

### 🎨 Visual Enhancements
- **Image-based visuals**:
  - Background image (`image/Board.jpg`) scaled to the virtual resolution
  - Ball sprite (`image/Ball.png`) rendered with proper scaling and effects
- **Advanced ball animations**:
  - **Pulsing animation**: Smooth scaling effects with sine wave motion
  - **Trail effect**: Dynamic motion blur trail that follows the ball's path
  - **Speed-based color tinting**: Ball changes color based on velocity (redder = faster)
  - **Enhanced rotation**: Dynamic ball rotation with spin physics

### ⚡ Interactive Speed Controls
- **Real-time speed adjustment**:
  - `+` or `=` keys: Increase ball speed (up to 2.5x multiplier)
  - `-` key: Decrease ball speed (down to 0.5x multiplier)
  - `0` key: Reset ball speed to normal (1.0x multiplier)
- **Speed indicators**: Real-time display of current speed multiplier
- **Smart speed limits**: Automatic capping to maintain fair gameplay

### 🎯 Gameplay Features
- **Round ball collisions**: Accurate circle–rectangle collision detection
- **Dynamic difficulty**:
  - Ball size scales with score (starts at `BALL_SIZE`, shrinks as max score rises)
  - Serve speed increases with score for faster rallies
- **Enhanced physics**:
  - Ball rotation and spin based on paddle impacts
  - Angular velocity with realistic damping
  - Improved edge collision detection

## 🎮 Controls

### Basic Game Controls
- **Player 1**: `W` / `S` (move up/down)
- **Player 2**: `↑` / `↓` (move up/down)
- **Start/Serve/Continue**: `Enter` / `Return`
- **Quit**: `Esc`

### 🚀 Speed Controls (During Play Only)
- **Increase Speed**: `+` or `=`
- **Decrease Speed**: `-`
- **Reset Speed**: `0`

## 🚀 How to Run

### Prerequisites
1. **Install LÖVE 2D** (11.x recommended): [Download from love2d.org](https://love2d.org/)
2. **Clone or download** this repository to your local machine

### Running the Game
- **Windows (PowerShell)**: `love .`
- **Alternative**: Drag this folder onto `love.exe`
- **Linux/Mac**: `love .` from the project directory

## 📁 Project Structure

```
Pongo_Redesign-/
├── 📄 main.lua           # Main game loop, rendering, input handling
├── 🎾 Ball.lua           # Enhanced ball physics, animations, speed controls
├── 🏓 Paddle.lua         # Paddle movement and rendering
├── 🔧 push.lua           # Virtual resolution scaling library
├── 🏗️ class.lua          # Minimal class helper for OOP
├── 🖼️ image/
│   ├── Board.jpg         # Game background
│   ├── Ball.png          # Ball sprite
│   └── Ball2.png         # Alternative ball sprite
├── 🔊 sounds/
│   ├── paddle_hit.wav    # Paddle collision sound
│   ├── wall_hit.wav      # Wall collision sound
│   ├── score.wav         # Scoring sound
│   └── *.mp3             # Additional sound effects
└── 📖 README.md          # This file
```

## ⚙️ Configuration

### Key Variables (in `main.lua`)
- `BALL_SIZE`: Base starting size for the ball (default: 50)
- `PADDLE_SPEED`: Movement speed for paddles (default: 200)
- `VIRTUAL_WIDTH/HEIGHT`: Game resolution (432x243)
- `WINDOW_WIDTH/HEIGHT`: Actual window size (1280x720)

### Speed Control Settings (in `Ball.lua`)
- `baseSpeed`: Default ball speed (200)
- `maxSpeed`: Maximum allowed speed (500)
- `minSpeed`: Minimum allowed speed (50)
- `speedMultiplier`: Current speed multiplier (1.0 - 2.5)

## 🎯 Technical Features

### Animation System
- **Trail Effect**: Configurable trail length and fade speed
- **Pulsing Animation**: Sine wave-based scaling with customizable frequency
- **Color Tinting**: Dynamic RGB values based on ball velocity
- **Rotation Physics**: Angular velocity with realistic damping

### Performance Optimizations
- Efficient trail rendering with alpha blending
- Optimized collision detection using circle-rectangle math
- Smart speed limiting to prevent game-breaking speeds
- Minimal memory allocation for trail effects

## 🎮 Gameplay Modes

### Dynamic Difficulty
- Ball size decreases as scores increase (minimum size protected)
- Serve speed increases with higher scores
- Progressive challenge scaling

### Speed Control Features
- Real-time speed adjustment during gameplay
- Visual feedback with color changes and UI indicators
- Speed controls only active during play state
- Automatic speed capping for balanced gameplay

## 🛠️ Development Notes

### Recent Modifications
- ✅ Added advanced ball animation system with pulsing and trail effects
- ✅ Implemented real-time speed controls with keyboard input
- ✅ Enhanced visual feedback with speed-based color tinting
- ✅ Added comprehensive UI indicators for speed controls
- ✅ Improved collision detection and physics simulation
- ✅ Optimized rendering performance for smooth gameplay

### Dependencies
- **LÖVE 2D Framework**: Core game engine
- **push.lua**: Virtual resolution scaling
- **class.lua**: Object-oriented programming helper

### Compatibility
- **LÖVE 2D Version**: 11.x recommended
- **Platform**: Windows, macOS, Linux
- **Performance**: Optimized for 60 FPS gameplay

### Screenshots
<img width="1870" height="1051" alt="image" src="https://github.com/user-attachments/assets/52fdd74a-1d02-4674-a028-1d46f6d8c3ba" />


## 📝 License & Credits

This enhanced Pong implementation builds upon the classic game design with modern features and visual enhancements. All modifications and improvements are documented in this README for easy understanding and further development.
