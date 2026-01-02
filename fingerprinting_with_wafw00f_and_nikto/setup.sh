#!/bin/bash

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo "========================================"
echo "Fingerprinting Tools Installation Script"
echo "========================================"
echo ""

# Function to check if a command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# Check and install wafw00f
echo -e "${YELLOW}[*] Checking for wafw00f...${NC}"
if command_exists wafw00f; then
    echo -e "${GREEN}[✓] wafw00f is already installed${NC}"
    wafw00f --version 2>/dev/null || echo "  (version info not available)"
else
    echo -e "${RED}[!] wafw00f is not installed${NC}"
    echo -e "${YELLOW}[*] Installing wafw00f via pip3...${NC}"
    
    # Check if pip3 is installed
    if ! command_exists pip3; then
        echo -e "${RED}[!] pip3 is not installed. Installing python3-pip...${NC}"
        sudo apt update
        sudo apt install -y python3-pip
    fi
    
    # Install wafw00f
    pip3 install git+https://github.com/EnableSecurity/wafw00f
    
    if command_exists wafw00f; then
        echo -e "${GREEN}[✓] wafw00f installed successfully${NC}"
    else
        echo -e "${RED}[✗] Failed to install wafw00f${NC}"
    fi
fi

echo ""

# Check and install nikto
echo -e "${YELLOW}[*] Checking for nikto...${NC}"
if command_exists nikto; then
    echo -e "${GREEN}[✓] nikto is already installed${NC}"
    nikto -Version 2>/dev/null || echo "  (version info not available)"
elif [ -f "$HOME/nikto/program/nikto.pl" ]; then
    echo -e "${GREEN}[✓] nikto is installed at $HOME/nikto/program/nikto.pl${NC}"
else
    echo -e "${RED}[!] nikto is not installed${NC}"
    echo -e "${YELLOW}[*] Installing nikto...${NC}"
    
    # Check if perl is installed
    if ! command_exists perl; then
        echo -e "${YELLOW}[*] Installing perl (required for nikto)...${NC}"
        sudo apt update && sudo apt install -y perl
    fi
    
    # Check if git is installed
    if ! command_exists git; then
        echo -e "${YELLOW}[*] Installing git...${NC}"
        sudo apt update && sudo apt install -y git
    fi
    
    # Clone nikto repository
    cd "$HOME"
    if [ -d "nikto" ]; then
        echo -e "${YELLOW}[*] Nikto directory already exists, removing...${NC}"
        rm -rf nikto
    fi
    
    git clone https://github.com/sullo/nikto
    
    if [ -d "nikto/program" ]; then
        cd nikto/program
        chmod +x ./nikto.pl
        
        # Create a symlink to make nikto available system-wide (optional)
        if [ ! -L "/usr/local/bin/nikto" ]; then
            echo -e "${YELLOW}[*] Creating symlink for easy access...${NC}"
            sudo ln -s "$HOME/nikto/program/nikto.pl" /usr/local/bin/nikto 2>/dev/null
        fi
        
        echo -e "${GREEN}[✓] nikto installed successfully at $HOME/nikto/program/nikto.pl${NC}"
        echo -e "${YELLOW}[*] You can run nikto with: $HOME/nikto/program/nikto.pl or just 'nikto' if symlink was created${NC}"
    else
        echo -e "${RED}[✗] Failed to install nikto${NC}"
    fi
fi

echo ""
echo "========================================"
echo -e "${GREEN}Installation check complete!${NC}"
echo "========================================"
echo ""

# Display usage information
echo "Usage examples:"
echo "  wafw00f <target_url>"
echo "  nikto -h <target_url>"
echo ""