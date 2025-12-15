# Environment Setup

This repository contains a portable Python environment bootstrapper using a
`requirements.txt` and a setup script.

## Setup Instructions

Clone the repository:

!! Do not copy, paste and run the git clone command without replacing YOUR_USERNAME with your github username Akosua maybe?
```bash
git clone https://github.com/YOUR_USERNAME/env-setup
cd env-setup
```
#Before you run ./setup.sh NOTE that the it will create a virtual env with a default name of ".venv"
#go in the setup.sh file and change ".venv" in this line  ENV_DIR=".venv" to a custom name perhaps ENV_DIR=".dataenv"? since you love data

##Run chmod to make the setup.sh executable and then run it 
```bash
chmod +x setup.sh
./setup.sh
```

# Activate your Virtial environment to maybe test if its working
```bash
source .venv/bin/activate
```

#Since you use VScode you can create a new .ipynb(Jupyter Notebook)
# and then add the your virtual env as a kernel using the UI


