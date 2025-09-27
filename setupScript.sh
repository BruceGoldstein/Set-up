#!/bin/bash

# OSINT macOS Setup Script
# This script sets up a macOS system for Open Source Intelligence work

set -e  # Exit on any error

echo "🔍 OSINT macOS Setup Script"
echo "================================"
echo "This script will install essential tools for OSINT work"
echo ""
echo "⚠️  Requirements:"
echo "   • macOS 11.0+ (for UTM compatibility)"
echo "   • 8GB+ RAM recommended (4GB minimum)"
echo "   • 50GB+ free disk space"
echo "   • Internet connection for downloads"
echo ""

# Check if running on macOS
if [[ "$OSTYPE" != "darwin"* ]]; then
    echo "❌ This script is designed for macOS only"
    exit 1
fi

# Function to check if command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# Function to install via Homebrew
brew_install() {
    if brew list "$1" &>/dev/null; then
        echo "✅ $1 is already installed"
    else
        echo "📦 Installing $1..."
        brew install "$1"
    fi
}

# Function to install cask via Homebrew
brew_cask_install() {
    if brew list --cask "$1" &>/dev/null; then
        echo "✅ $1 is already installed"
    else
        echo "📱 Installing $1..."
        brew install --cask "$1"
    fi
}

echo "🍺 Installing Homebrew..."
if ! command_exists brew; then
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    
    # Add Homebrew to PATH for Apple Silicon Macs
    if [[ $(uname -m) == "arm64" ]]; then
        echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
        eval "$(/opt/homebrew/bin/brew shellenv)"
    fi
else
    echo "✅ Homebrew is already installed"
    brew update
fi

echo ""
echo "🔧 Installing Core Development Tools..."

# Install Git
brew_install "git"

# Install Python (includes pip)
brew_install "python@3.11"

# Ensure pip is up to date
echo "📦 Updating pip..."
python3 -m pip install --upgrade pip

echo ""
echo "📝 Installing Note-taking and Documentation Tools..."

# Install Obsidian
brew_cask_install "obsidian"

# Install additional text editors
brew_cask_install "visual-studio-code"

echo ""
echo "🔍 Installing OSINT-Specific Tools..."

# Web browsers for OSINT
brew_cask_install "firefox"
brew_cask_install "tor-browser"

# Network tools
brew_install "nmap"
brew_install "wget"
brew_install "curl"
brew_install "httpie"

# Image and metadata analysis
brew_install "exiftool"
brew_install "imagemagick"

# Archive and data processing
brew_install "jq"          # JSON processor
brew_install "yq"          # YAML processor
brew_install "csvkit"      # CSV tools

# Social media and web scraping tools via pip
echo "🐍 Installing Python OSINT packages..."
python3 -m pip install --user \
    requests \
    beautifulsoup4 \
    scrapy \
    selenium \
    tweepy \
    instaloader \
    youtube-dl \
    shodan \
    censys \
    dnspython \
    whois \
    pillow \
    pandas \
    matplotlib \
    networkx \
    folium \
    osrframework \
    recon-ng \
    theHarvester

# Install additional useful command-line tools
brew_install "tree"        # Directory tree viewer
brew_install "htop"        # System monitor
brew_install "tldr"        # Simplified man pages
brew_install "fzf"         # Fuzzy finder

echo ""
echo "🌐 Installing Additional OSINT Applications..."

# Install additional useful applications
brew_cask_install "wireshark"      # Network protocol analyzer
brew_cask_install "maltego"        # OSINT and forensics application
brew_cask_install "gephi"          # Network analysis and visualization

# Install Chrome (useful for extensions)
brew_cask_install "google-chrome"

# Install Brave browser (privacy-focused)
brew_cask_install "brave-browser"

echo ""
echo "🔐 Installing VPN and Virtualization Tools..."

# Install NordVPN
brew_cask_install "nordvpn"

# Install UTM for virtualization
brew_cask_install "utm"

echo ""
echo "⚙️  Configuring Git..."
echo "Please enter your Git configuration details:"
read -p "Enter your name: " git_name
read -p "Enter your email: " git_email

git config --global user.name "$git_name"
git config --global user.email "$git_email"
git config --global init.defaultBranch main

echo ""
echo "📁 Creating OSINT workspace..."
mkdir -p ~/OSINT/{investigations,tools,resources,reports,vms}
mkdir -p ~/OSINT/tools/{scripts,wordlists,datasets}

# Create a simple README for the workspace
cat > ~/OSINT/README.md << EOF
# OSINT Workspace

This directory contains your OSINT investigation workspace.

## Directory Structure
- \`investigations/\` - Active and completed investigations
- \`tools/\` - Custom scripts and tools
- \`resources/\` - Reference materials and datasets
- \`reports/\` - Investigation reports and findings
- \`vms/\` - Virtual machine images and configs

## Useful Commands
- \`exiftool image.jpg\` - Extract metadata from images
- \`nmap -sn 192.168.1.0/24\` - Network discovery
- \`whois domain.com\` - Domain information
- \`dig domain.com\` - DNS lookup

## Python OSINT Libraries
Run \`python3 -c "import requests, bs4, pandas; print('OSINT Python environment ready!')"\` to test your setup.

## Virtual Machines
- Store Kali Linux and other VM images in the \`vms/\` directory
- UTM configuration files are typically stored in ~/Library/Containers/com.utmapp.UTM/
EOF

echo ""
echo "💾 VM Setup Preparation..."
echo "Creating VM storage directory: ~/OSINT/vms/"

# Optionally download Kali Linux (user choice due to file size)
read -p "Would you like to download Kali Linux VM image now? (Large download ~3GB) [y/N]: " download_kali
if [[ $download_kali =~ ^[Yy]$ ]]; then
    echo "📥 Downloading Kali Linux VMware image..."
    echo "This may take a while depending on your connection..."
    cd ~/OSINT/vms/
    wget "https://cdimage.kali.org/kali-2024.2/kali-linux-2024.2-vmware-amd64.7z" -O kali-linux-vmware.7z
    
    # Install 7zip if needed for extraction
    brew_install "p7zip"
    echo "📦 Extracting Kali Linux image..."
    7z x kali-linux-vmware.7z
    echo "✅ Kali Linux image ready for UTM import"
    cd - > /dev/null
else
    echo "⏭️  Skipping Kali download. You can download it later from:"
    echo "   https://www.kali.org/get-kali/#kali-virtual-machines"
fi

echo ""
echo "🔐 Security and Privacy Setup..."

# Install privacy-focused tools
brew_install "tor"
brew_cask_install "little-snitch"  # Network monitor

echo ""
echo "✅ Installation Complete!"
echo "================================"
echo ""
echo "🎉 Your OSINT macOS environment is ready!"
echo ""
echo "📍 What was installed:"
echo "   • Core tools: Git, Python 3.11, pip"
echo "   • Note-taking: Obsidian, VS Code"
echo "   • Browsers: Firefox, Tor Browser, Chrome, Brave"
echo "   • Network tools: nmap, wget, curl, httpie"
echo "   • Analysis tools: exiftool, jq, csvkit"
echo "   • Security: NordVPN, Little Snitch, Tor"
echo "   • Virtualization: UTM"
echo "   • Python OSINT libraries"
echo "   • OSINT workspace: ~/OSINT/"
echo ""
echo "🚀 Next steps:"
echo "   1. Open Obsidian and set up your vault in ~/OSINT/"
echo "   2. Configure NordVPN with your account"
echo "   3. Set up Kali Linux in UTM (see instructions below)"
echo "   4. Configure browser extensions for OSINT"
echo "   5. Review the workspace structure in ~/OSINT/"
echo "   6. Test your Python environment: python3 --version"
echo ""
echo "🐧 Setting up Kali Linux in UTM:"
echo "   1. Download Kali Linux VM image from:"
echo "      https://www.kali.org/get-kali/#kali-virtual-machines"
echo "   2. Choose 'VMware' version (works with UTM)"
echo "   3. Open UTM and create new VM:"
echo "      - Click 'Create a New Virtual Machine'"
echo "      - Select 'Virtualize'"
echo "      - Choose 'Linux'"
echo "      - Import the downloaded Kali image"
echo "      - Allocate 4GB+ RAM and 2+ CPU cores"
echo "   4. Default Kali credentials: kali/kali"
echo "   5. Update Kali after first boot: sudo apt update && sudo apt upgrade"
echo ""
echo "💡 Tip: Restart your terminal to ensure all PATH updates take effect"
echo ""
echo "Happy investigating! 🔍"
