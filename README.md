# Usagi Dodge Dash

A fast dodge game built with dodge game built with the Usagi Engine, ported from [my first C++ game](https://github.com/Pac-Dessert1436/MyFirstCppGame.git). **Survive as long as you can by dodging falling enemies!**

## Features

- 🎮 **Fast-Paced Gameplay**: Dodge colorful falling circles
- 📈 **Difficulty Scaling**: Game gets harder as your score increases
- ❤️ **Lives System**: 5 lives to survive
- 📊 **Score Tracking**: Earn points for each enemy avoided
- 🎨 **Colorful Graphics**: Beautiful pixel art style
- ⏸️ **Pause Menu**: Take a break whenever you need

## Getting Started

### Prerequisites

You need to have the Usagi Engine installed. Visit [usagiengine.com](https://usagiengine.com) for installation instructions.

### Installation

Clone or download this repository, and then navigate to the project directory:

```bash
git clone https://github.com/Pac-Dessert1436/usagi-dodge-dash.git
cd usagi-dodge-dash
```

### Running the Game

```bash
usagi dev
```

This will start the game in development mode with live reload enabled.

## How to Play

1. Press **SPACE** on the title screen to start
2. Use **LEFT** and **RIGHT** arrow keys (or **A** and **D**) to move your character
3. Dodge the falling circles
4. Earn 10 points for each enemy that passes you
5. Avoid collisions - you have 5 lives!
6. Press **P** to pause the game
7. Press **SPACE** to resume or restart

## Controls

| Action | Key |
|--------|-----|
| Move Left | ← or A |
| Move Right | → or D |
| Pause | P |
| Start/Resume/Restart | SPACE |
| Quit | ESC (from Game Over) |

## Game Mechanics

- **Player**: Green rectangle at the bottom of the screen
- **Enemies**: Colorful circles that fall from the top
- **Scoring**: 10 points per avoided enemy
- **Lives**: 5 lives, game over when lives reach 0
- **Difficulty**: Enemy spawn rate increases as score increases (max speed at 350+ score)

## Project Structure

```
usagi-dodge-dash/
├── main.lua          # Main game logic
├── USAGI.md          # Usagi Engine documentation
├── README.md         # This file
├── LICENSE           # MIT License
└── meta/
    └── usagi.lua     # API type stubs
```

## Acknowledgments

- Built with [Usagi Engine](https://usagiengine.com)
- Created by Brett Chalupa

## Contributing

Feel free to submit issues and pull requests!

## License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.