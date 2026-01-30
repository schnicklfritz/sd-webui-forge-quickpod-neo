#!/bin/bash
# Install FlashAttention for faster generation

set -e

echo "=== Installing FlashAttention ==="

# Activate venv
source /app/venv/bin/activate

# Check if already installed
if python -c "import flash_attn" 2>/dev/null; then
    echo "FlashAttention already installed"
    exit 0
fi

# Check GPU compute capability
COMPUTE_CAP=$(python -c "import torch; print(torch.cuda.get_device_capability()[0] if torch.cuda.is_available() else 0)")

if [ "$COMPUTE_CAP" -lt 7 ]; then
    echo "✗ FlashAttention requires GPU compute capability >= 7.5"
    echo "Your GPU has compute capability: $COMPUTE_CAP.x"
    exit 1
fi

# Install FlashAttention (this takes a while - it compiles from source)
echo "Installing flash-attn (this may take 5-10 minutes)..."
pip install flash-attn --no-build-isolation

# Verify installation
if python -c "import flash_attn" 2>/dev/null; then
    echo "✓ FlashAttention installed successfully"
    echo ""
    echo "To use FlashAttention, add --flash to COMMANDLINE_ARGS"
    echo "Or disable with --disable-flash"
else
    echo "✗ FlashAttention installation failed"
    exit 1
fi
