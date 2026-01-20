#!/bin/bash

#===============================================================================
# p5.js 2.x Project Generator - CLI Edition
# 
# A bash script to quickly scaffold p5.js 2.x projects
# Replicates the VS Code extension functionality for use in any editor
#
# Usage: ./create-p5-project.sh <project-name> [options]
#
# Options:
#   --offline    Download p5.js locally instead of using CDN
#   --sound      Include p5.sound addon
#   --full       Use full p5.js instead of minified (better error messages)
#   --serve      Start local server after creation
#   --port PORT  Specify server port (default: 8080)
#   --help       Show this help message
#===============================================================================

set -e

# Configuration
P5_VERSION="2.1.1"
P5_SOUND_VERSION="0.2.0"
P5_CDN="https://cdn.jsdelivr.net/npm/p5@${P5_VERSION}/lib"
P5_SOUND_CDN="https://cdn.jsdelivr.net/npm/p5.sound@${P5_SOUND_VERSION}/dist/p5.sound.min.js"
DEFAULT_PORT=8080

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color
BOLD='\033[1m'

# Default options
USE_OFFLINE=false
INCLUDE_SOUND=false
USE_FULL_LIBRARY=false
START_SERVER=false
SERVER_PORT=$DEFAULT_PORT
PROJECT_NAME=""

#-------------------------------------------------------------------------------
# Helper Functions
#-------------------------------------------------------------------------------

print_banner() {
    echo -e "${CYAN}"
    echo "╔═══════════════════════════════════════════════════════════╗"
    echo "║           p5.js 2.x Project Generator                     ║"
    echo "║                   CLI Edition                             ║"
    echo "╚═══════════════════════════════════════════════════════════╝"
    echo -e "${NC}"
}

print_help() {
    print_banner
    echo "Usage: $0 <project-name> [options]"
    echo ""
    echo "Options:"
    echo "  --offline    Download p5.js locally instead of using CDN"
    echo "  --sound      Include p5.sound addon for audio functionality"
    echo "  --full       Use full p5.js library (includes friendly error messages)"
    echo "  --serve      Start a local server after creating the project"
    echo "  --port PORT  Specify port for local server (default: ${DEFAULT_PORT})"
    echo "  --help       Show this help message"
    echo ""
    echo "Examples:"
    echo "  $0 my-sketch                    # Basic CDN project"
    echo "  $0 my-sketch --offline          # Offline project"
    echo "  $0 my-sketch --offline --sound  # Offline with audio"
    echo "  $0 my-sketch --serve            # Create and serve immediately"
    echo ""
}

print_success() {
    echo -e "${GREEN}✓${NC} $1"
}

print_info() {
    echo -e "${BLUE}ℹ${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}⚠${NC} $1"
}

print_error() {
    echo -e "${RED}✗${NC} $1"
}

#-------------------------------------------------------------------------------
# Parse Arguments
#-------------------------------------------------------------------------------

parse_args() {
    while [[ $# -gt 0 ]]; do
        case $1 in
            --offline)
                USE_OFFLINE=true
                shift
                ;;
            --sound)
                INCLUDE_SOUND=true
                shift
                ;;
            --full)
                USE_FULL_LIBRARY=true
                shift
                ;;
            --serve)
                START_SERVER=true
                shift
                ;;
            --port)
                SERVER_PORT="$2"
                shift 2
                ;;
            --help|-h)
                print_help
                exit 0
                ;;
            -*)
                print_error "Unknown option: $1"
                echo "Use --help for usage information"
                exit 1
                ;;
            *)
                if [[ -z "$PROJECT_NAME" ]]; then
                    PROJECT_NAME="$1"
                else
                    print_error "Multiple project names provided"
                    exit 1
                fi
                shift
                ;;
        esac
    done

    if [[ -z "$PROJECT_NAME" ]]; then
        print_error "Project name is required"
        echo "Use --help for usage information"
        exit 1
    fi

    # Validate project name
    if [[ ! "$PROJECT_NAME" =~ ^[a-zA-Z0-9_-]+$ ]]; then
        print_error "Project name can only contain letters, numbers, hyphens, and underscores"
        exit 1
    fi
}

#-------------------------------------------------------------------------------
# Create Project Structure
#-------------------------------------------------------------------------------

create_directories() {
    print_info "Creating project structure..."
    
    mkdir -p "$PROJECT_NAME"
    mkdir -p "$PROJECT_NAME/css"
    mkdir -p "$PROJECT_NAME/assets"
    
    if [[ "$USE_OFFLINE" == true ]]; then
        mkdir -p "$PROJECT_NAME/js"
        if [[ "$INCLUDE_SOUND" == true ]]; then
            mkdir -p "$PROJECT_NAME/js/addons"
        fi
    fi
    
    print_success "Created directory structure"
}

#-------------------------------------------------------------------------------
# Generate HTML File
#-------------------------------------------------------------------------------

create_html() {
    local html_file="$PROJECT_NAME/index.html"
    local p5_script=""
    local sound_script=""
    
    if [[ "$USE_OFFLINE" == true ]]; then
        if [[ "$USE_FULL_LIBRARY" == true ]]; then
            p5_script='<script src="js/p5.js"></script>'
        else
            p5_script='<script src="js/p5.min.js"></script>'
        fi
        if [[ "$INCLUDE_SOUND" == true ]]; then
            sound_script='<script src="js/addons/p5.sound.min.js"></script>'
        fi
    else
        p5_script="<script src=\"${P5_CDN}/p5.min.js\"></script>"
        if [[ "$INCLUDE_SOUND" == true ]]; then
            sound_script="<script src=\"${P5_SOUND_CDN}\"></script>"
        fi
    fi
    
    cat > "$html_file" << EOF
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${PROJECT_NAME}</title>
    <link rel="stylesheet" href="css/style.css">
    ${p5_script}
    ${sound_script}
</head>
<body>
    <script src="sketch.js"></script>
</body>
</html>
EOF
    
    print_success "Created index.html"
}

#-------------------------------------------------------------------------------
# Generate JavaScript Sketch
#-------------------------------------------------------------------------------

create_sketch() {
    local js_file="$PROJECT_NAME/sketch.js"
    
    cat > "$js_file" << 'EOF'
// p5.js 2.x Sketch
// Edit this file to create your artwork!

function setup() {
  // Canvas setup - runs once at the start
  createCanvas(800, 600);
}

function draw() {
  // Main animation loop - runs continuously
  background(220);
  
  // Your creative code here!
  // Example: draw a circle at mouse position
  fill(100, 150, 255);
  noStroke();
  circle(mouseX, mouseY, 50);
}

// Uncomment to use these event handlers:

// function mousePressed() {
//   // Runs when mouse is pressed
// }

// function keyPressed() {
//   // Runs when a key is pressed
//   // Use 'key' or 'keyCode' to check which key
// }

// function windowResized() {
//   // Runs when browser window is resized
//   resizeCanvas(windowWidth, windowHeight);
// }
EOF
    
    print_success "Created sketch.js"
}

#-------------------------------------------------------------------------------
# Generate CSS
#-------------------------------------------------------------------------------

create_css() {
    local css_file="$PROJECT_NAME/css/style.css"
    
    cat > "$css_file" << 'EOF'
/* p5.js Project Styles */

html, body {
    margin: 0;
    padding: 0;
    overflow: hidden;
    background-color: #1a1a2e;
}

/* Center the canvas */
main, canvas {
    display: block;
}

/* Optional: Make canvas fill the window */
/* 
body {
    display: flex;
    justify-content: center;
    align-items: center;
    min-height: 100vh;
}
*/
EOF
    
    print_success "Created style.css"
}

#-------------------------------------------------------------------------------
# Generate README
#-------------------------------------------------------------------------------

create_readme() {
    local readme_file="$PROJECT_NAME/README.md"
    local mode_info=""
    
    if [[ "$USE_OFFLINE" == true ]]; then
        mode_info="This project includes p5.js locally and works offline."
    else
        mode_info="This project loads p5.js from CDN (requires internet connection)."
    fi
    
    cat > "$readme_file" << EOF
# ${PROJECT_NAME}

A p5.js 2.x creative coding project.

## About

${mode_info}

## Getting Started

1. Start a local server:
   \`\`\`bash
   # Using Python
   python3 -m http.server 8080
   
   # Or using Node.js
   npx http-server -p 8080
   \`\`\`

2. Open http://localhost:8080 in your browser

3. Edit \`sketch.js\` to create your artwork!

## Project Structure

\`\`\`
${PROJECT_NAME}/
├── index.html      # Main HTML file
├── sketch.js       # Your p5.js code (edit this!)
├── css/
│   └── style.css   # Styles
├── assets/         # Images, sounds, fonts, data files
└── README.md       # This file
\`\`\`

## Resources

- [p5.js Reference](https://p5js.org/reference/)
- [p5.js Examples](https://p5js.org/examples/)
- [p5.js 2.0 Beta](https://beta.p5js.org/)

## Created With

Generated using p5.js Project Generator CLI
- p5.js version: ${P5_VERSION}
EOF

    if [[ "$INCLUDE_SOUND" == true ]]; then
        echo "- p5.sound version: ${P5_SOUND_VERSION}" >> "$readme_file"
    fi
    
    print_success "Created README.md"
}

#-------------------------------------------------------------------------------
# Download Libraries (Offline Mode)
#-------------------------------------------------------------------------------

download_libraries() {
    if [[ "$USE_OFFLINE" != true ]]; then
        return
    fi
    
    print_info "Downloading p5.js libraries..."
    
    local lib_file="p5.min.js"
    if [[ "$USE_FULL_LIBRARY" == true ]]; then
        lib_file="p5.js"
    fi
    
    # Download p5.js
    if command -v curl &> /dev/null; then
        curl -sL "${P5_CDN}/${lib_file}" -o "$PROJECT_NAME/js/${lib_file}"
    elif command -v wget &> /dev/null; then
        wget -q "${P5_CDN}/${lib_file}" -O "$PROJECT_NAME/js/${lib_file}"
    else
        print_error "Neither curl nor wget found. Please install one to download libraries."
        print_warning "You can manually download from: ${P5_CDN}/${lib_file}"
        return 1
    fi
    print_success "Downloaded ${lib_file}"
    
    # Download p5.sound if requested
    if [[ "$INCLUDE_SOUND" == true ]]; then
        if command -v curl &> /dev/null; then
            curl -sL "${P5_SOUND_CDN}" -o "$PROJECT_NAME/js/addons/p5.sound.min.js"
        elif command -v wget &> /dev/null; then
            wget -q "${P5_SOUND_CDN}" -O "$PROJECT_NAME/js/addons/p5.sound.min.js"
        fi
        print_success "Downloaded p5.sound.min.js"
    fi
}

#-------------------------------------------------------------------------------
# Start Local Server
#-------------------------------------------------------------------------------

start_server() {
    if [[ "$START_SERVER" != true ]]; then
        return
    fi
    
    cd "$PROJECT_NAME"
    
    echo ""
    print_info "Starting local server on port ${SERVER_PORT}..."
    echo -e "${CYAN}Open ${BOLD}http://localhost:${SERVER_PORT}${NC}${CYAN} in your browser${NC}"
    echo -e "${YELLOW}Press Ctrl+C to stop the server${NC}"
    echo ""
    
    if command -v python3 &> /dev/null; then
        python3 -m http.server "$SERVER_PORT"
    elif command -v python &> /dev/null; then
        python -m http.server "$SERVER_PORT"
    elif command -v npx &> /dev/null; then
        npx http-server -p "$SERVER_PORT"
    else
        print_error "No suitable server found (python3, python, or npx)"
        print_info "Install Python or Node.js to use the --serve option"
        exit 1
    fi
}

#-------------------------------------------------------------------------------
# Print Summary
#-------------------------------------------------------------------------------

print_summary() {
    echo ""
    echo -e "${GREEN}${BOLD}═══════════════════════════════════════════════════════════${NC}"
    echo -e "${GREEN}${BOLD}  Project '${PROJECT_NAME}' created successfully!${NC}"
    echo -e "${GREEN}${BOLD}═══════════════════════════════════════════════════════════${NC}"
    echo ""
    echo -e "  ${CYAN}Mode:${NC}     $(if [[ "$USE_OFFLINE" == true ]]; then echo "Offline (local libraries)"; else echo "Online (CDN)"; fi)"
    echo -e "  ${CYAN}p5.js:${NC}    v${P5_VERSION} $(if [[ "$USE_FULL_LIBRARY" == true ]]; then echo "(full)"; else echo "(minified)"; fi)"
    if [[ "$INCLUDE_SOUND" == true ]]; then
        echo -e "  ${CYAN}p5.sound:${NC} v${P5_SOUND_VERSION}"
    fi
    echo ""
    echo -e "  ${BOLD}Next steps:${NC}"
    echo -e "    1. cd ${PROJECT_NAME}"
    echo -e "    2. python3 -m http.server ${SERVER_PORT}"
    echo -e "    3. Open ${CYAN}http://localhost:${SERVER_PORT}${NC}"
    echo -e "    4. Edit ${BOLD}sketch.js${NC} and refresh browser"
    echo ""
}

#-------------------------------------------------------------------------------
# Main
#-------------------------------------------------------------------------------

main() {
    print_banner
    parse_args "$@"
    
    # Check if directory already exists
    if [[ -d "$PROJECT_NAME" ]]; then
        print_warning "Directory '$PROJECT_NAME' already exists"
        read -p "Overwrite? (y/N) " -n 1 -r
        echo
        if [[ ! $REPLY =~ ^[Yy]$ ]]; then
            print_info "Aborted"
            exit 0
        fi
        rm -rf "$PROJECT_NAME"
    fi
    
    create_directories
    create_html
    create_sketch
    create_css
    create_readme
    download_libraries
    
    print_summary
    start_server
}

main "$@"
