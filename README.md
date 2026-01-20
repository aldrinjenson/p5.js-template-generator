# 🎨 p5.js Template Generator

<p align="center">
  <img src="https://img.shields.io/badge/p5.js-2.1.1-ED225D?style=for-the-badge&logo=p5.js&logoColor=white" alt="p5.js">
  <img src="https://img.shields.io/badge/Shell-Bash-4EAA25?style=for-the-badge&logo=gnu-bash&logoColor=white" alt="Bash">
  <img src="https://img.shields.io/badge/License-MIT-blue?style=for-the-badge" alt="License">
</p>

<p align="center">
  <b>A command-line tool to quickly scaffold p5.js 2.x projects</b><br>
  <i>Perfect for creative coding, Nature of Code exercises, and rapid prototyping</i>
</p>

---

## ✨ Features

- 🚀 **Instant Setup** – Generate complete p5.js projects in seconds
- 📡 **Online Mode** – Load p5.js from CDN (lightweight, always up-to-date)
- 💾 **Offline Mode** – Download p5.js locally (works without internet)
- 🔊 **p5.sound Support** – Optional audio addon for sound visualizations
- 🖥️ **Built-in Server** – Serve projects with Python or Node.js
- 📁 **Multi-project Workflow** – Manage multiple sketches with a beautiful index page

## 🚀 Quick Start

### Installation

```bash
# Clone the repository
git clone https://github.com/aldrinjenson/p5.js-template-generator.git

# Navigate to the directory
cd p5.js-template-generator

# Make scripts executable
chmod +x create-p5-project.sh serve-sketches.sh
```

### Create Your First Sketch

```bash
# Basic project (uses CDN)
./create-p5-project.sh my-sketch

# Navigate and run
cd my-sketch
python3 -m http.server 8080
# Open http://localhost:8080
```

## 📖 Usage

### Command Options

```bash
./create-p5-project.sh <project-name> [options]
```

| Option | Description |
|--------|-------------|
| `--offline` | Download p5.js locally instead of using CDN |
| `--sound` | Include p5.sound addon for audio functionality |
| `--full` | Use full p5.js (with friendly error messages) |
| `--serve` | Start local server after creating project |
| `--port PORT` | Specify server port (default: 8080) |
| `--help` | Show help message |

### Examples

```bash
# Simple CDN-based project
./create-p5-project.sh bouncing-ball

# Offline project with audio support
./create-p5-project.sh audio-visualizer --offline --sound

# Create and immediately serve
./create-p5-project.sh particles --serve --port 3000

# Development mode with better error messages
./create-p5-project.sh learning-sketch --offline --full
```

## 📁 Generated Project Structure

```
your-project/
├── index.html          # Main HTML file
├── sketch.js           # Your p5.js code (edit this!)
├── css/
│   └── style.css       # Styles (full-screen canvas)
├── js/                 # (offline mode only)
│   └── p5.min.js       # p5.js library
│   └── addons/         # (if --sound flag used)
│       └── p5.sound.min.js
├── assets/             # Images, sounds, fonts
└── README.md           # Project documentation
```

## 🎯 Multi-Project Workflow

Perfect for working through [Nature of Code](https://natureofcode.com/) or organizing multiple experiments:

```bash
# Create a sketches directory
mkdir sketches && cd sketches

# Generate multiple projects
../create-p5-project.sh chapter1-vectors
../create-p5-project.sh chapter2-forces
../create-p5-project.sh chapter3-oscillation

# Serve all with a beautiful index page
cd ..
./serve-sketches.sh sketches 8080
# Open http://localhost:8080/.sketch-index.html
```

<p align="center">
  <img src="https://via.placeholder.com/600x300/1a1a2e/e94560?text=Sketch+Index+Page" alt="Sketch Index">
</p>

## 🎨 Starter Template

The generated `sketch.js` includes helpful comments:

```javascript
function setup() {
  createCanvas(800, 600);
}

function draw() {
  background(220);
  
  // Your creative code here!
  fill(100, 150, 255);
  circle(mouseX, mouseY, 50);
}
```

## 💡 Pro Tips

### Hot Reloading
```bash
# Install browser-sync for auto-refresh on file changes
npm install -g browser-sync
browser-sync start --server --files "*.js, *.html, css/*.css"
```

### Quick Serve Anywhere
```bash
# Using Python (built-in)
python3 -m http.server 8080

# Using Node.js
npx http-server -p 8080

# Using serve (npm)
npx serve .
```

### Debug Mode
Use `--full` flag during development for friendly p5.js error messages that help you learn.

## 📚 Resources

- [p5.js Reference](https://p5js.org/reference/) - Official documentation
- [p5.js Examples](https://p5js.org/examples/) - Learn by example
- [Nature of Code](https://natureofcode.com/) - Amazing creative coding book
- [The Coding Train](https://thecodingtrain.com/) - Video tutorials by Daniel Shiffman
- [OpenProcessing](https://openprocessing.org/) - Community sketches

## 🤝 Contributing

Contributions are welcome! Feel free to:

- 🐛 Report bugs
- 💡 Suggest features
- 🔧 Submit pull requests

## 📄 License

MIT License - feel free to use this for any project!

---

<p align="center">
  <i>Happy creative coding! 🎨✨</i>
</p>

<p align="center">
  <a href="https://p5js.org/">
    <img src="https://img.shields.io/badge/Made%20for-p5.js-ED225D?style=flat-square" alt="Made for p5.js">
  </a>
</p>
