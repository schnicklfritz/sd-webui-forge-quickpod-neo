#!/bin/bash
# Install SageAttention for faster generation

set -e

echo "=== Installing SageAttention ==="

# Activate venv
source /app/venv/bin/activate

# Check if already installed
if python -c "import sageattention" 2>/dev/null; then
    echo "SageAttention already installed"
    exit 0
fi

# Install SageAttention and Triton
echo "Installing sageattention and triton..."
pip install sageattention triton

# Verify installation
if python -c "import sageattention" 2>/dev/null; then
    echo "✓ SageAttention installed successfully"
    echo ""
    echo "To use SageAttention, add --sage to COMMANDLINE_ARGS"
    echo "Or disable with --disable-sage"
else
    echo "✗ SageAttention installation failed"
    exit 1
fi
