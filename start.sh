#!/bin/bash

# Enable error handling
set -e

# Debug information
echo "=== Debug Information ==="
echo "Current user: $(whoami)"
echo "Current directory: $(pwd)"
echo "Python path: $(which python)"
echo "Jupyter path: $(which jupyter)"
echo "Script location: $(ls -la /app/start.sh)"
echo "========================="
echo ""

# Print system info
echo "=== System Information ==="
python -c "import torch; print(f'PyTorch version: {torch.__version__}'); print(f'CUDA available: {torch.cuda.is_available()}'); print(f'CUDA version: {torch.version.cuda if torch.cuda.is_available() else \"N/A\"}')"
echo "========================="
echo ""

# Start JupyterLab with token generation
echo "Starting JupyterLab..."
echo "=========================================="
echo "JupyterLab is starting..."
echo "Check the logs below for the access token"
echo "URL: http://localhost:8888/lab"
echo "=========================================="
echo ""

exec jupyter lab --ip=0.0.0.0 --port=8888 --no-browser --allow-root
