#!/bin/bash
set -e

echo "=== SD WebUI Forge Classic Neo - QuickPod Startup ==="

# Create workspace directory structure
mkdir -p /workspace/models/{Stable-diffusion,Lora,VAE,ESRGAN,embeddings}
mkdir -p /workspace/{outputs,extensions,config}

# Symlink workspace to app directories for persistence
ln -sf /workspace/models /app/models
ln -sf /workspace/outputs /app/outputs
ln -sf /workspace/extensions /app/extensions
ln -sf /workspace/config /app/config

# Set permissions
chmod -R 755 /workspace

# Verify Python version
echo "Checking Python version..."
python --version | grep "3.11" || {
    echo "ERROR: Python 3.11 required but $(python --version) found"
    exit 1
}

# Verify GPU availability
if command -v nvidia-smi &> /dev/null; then
    echo "GPU detected:"
    nvidia-smi --query-gpu=name,memory.total --format=csv,noheader
else
    echo "WARNING: No GPU detected. WebUI will run in CPU mode (very slow)"
fi

# Activate virtual environment
source /app/venv/bin/activate

# Verify PyTorch CUDA
echo "Checking PyTorch CUDA availability..."
python -c "import torch; print(f'PyTorch CUDA: {torch.cuda.is_available()}'); print(f'CUDA Version: {torch.version.cuda}'); print(f'Device: {torch.cuda.get_device_name(0) if torch.cuda.is_available() else \"N/A\"}')"

echo ""
echo "=== Startup Complete ==="
echo ""
echo "Quick Start Commands:"
echo "  Start WebUI:    cd /app && source venv/bin/activate && python launch.py"
echo "  Install Sage:   bash /app/scripts/install-sage.sh"
echo "  Install Flash:  bash /app/scripts/install-flash.sh"
echo "  Advanced Setup: bash /app/scripts/configure-advanced.sh"
echo ""
echo "Access WebUI at: https://your-quickpod-url:7860"
echo ""
