#!/usr/bin/env bash

set -e  # Exit on error

ENV_DIR=".venv"

echo "Setting up Python environment..."

# Check if python3 exists
if ! command -v python3 &> /dev/null; then
    echo "Python3 not found. Installing..."

    if command -v apt &> /dev/null; then
        sudo apt update
        sudo apt install -y python3 python3-venv python3-pip
    elif command -v brew &> /dev/null; then
        brew install python
    else
        echo " Could not auto-install Python. Install manually and rerun."
        exit 1
    fi
fi

# 1. Create virtual environment if it doesn't exist
if [ ! -d "$ENV_DIR" ]; then
    echo " Creating virtual environment..."
    python3 -m venv $ENV_DIR
else
    echo " Virtual environment already exists."
fi

# 2. Activate virtual environment
source $ENV_DIR/bin/activate

# 3. Upgrade pip
echo "Upgrading pip..."
pip install --upgrade pip

# 4. Install dependencies
echo "Installing requirements..."
pip install -r requirements.txt

echo " Setup complete! run the following in the terminal to activate virtual env:"
echo "source $ENV_DIR/bin/activate"
echo
echo "Now you can add the env to as your kernel for the jupyter notebook in vscode."


