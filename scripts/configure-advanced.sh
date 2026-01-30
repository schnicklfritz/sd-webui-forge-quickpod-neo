#!/bin/bash
# Interactive script to configure advanced settings

set -e

echo "==================================="
echo "SD WebUI Forge Classic Neo - Advanced Configuration"
echo "==================================="
echo ""

# Detect GPU VRAM
if command -v nvidia-smi &> /dev/null; then
    VRAM=$(nvidia-smi --query-gpu=memory.total --format=csv,noheader,nounits | head -n1)
    GPU_NAME=$(nvidia-smi --query-gpu=name --format=csv,noheader | head -n1)
    echo "Detected GPU: $GPU_NAME"
    echo "Total VRAM: ${VRAM}MB"
    echo ""
else
    echo "WARNING: No GPU detected!"
    VRAM=0
fi

# Memory management recommendations
echo "=== Memory Management ==="
echo ""
if [ "$VRAM" -ge 20000 ]; then
    echo "Recommended for ${VRAM}MB VRAM:"
    echo "  COMMANDLINE_ARGS='--listen --port 7860 --api --xformers --no-half-vae'"
    RECOMMENDED_ARGS="--listen --port 7860 --api --xformers --no-half-vae"
elif [ "$VRAM" -ge 10000 ]; then
    echo "Recommended for ${VRAM}MB VRAM:"
    echo "  COMMANDLINE_ARGS='--listen --port 7860 --api --xformers --medvram --no-half-vae'"
    RECOMMENDED_ARGS="--listen --port 7860 --api --xformers --medvram --no-half-vae"
else
    echo "Recommended for ${VRAM}MB VRAM:"
    echo "  COMMANDLINE_ARGS='--listen --port 7860 --api --xformers --lowvram --no-half-vae'"
    RECOMMENDED_ARGS="--listen --port 7860 --api --xformers --lowvram --no-half-vae"
fi

echo ""
read -p "Apply recommended settings? (y/n): " APPLY_RECOMMENDED

if [ "$APPLY_RECOMMENDED" = "y" ] || [ "$APPLY_RECOMMENDED" = "Y" ]; then
    export COMMANDLINE_ARGS="$RECOMMENDED_ARGS"
    echo "✓ Settings applied to current session"
    echo ""
    echo "To make permanent, add this to your QuickPod template:"
    echo "  -e COMMANDLINE_ARGS=\"$RECOMMENDED_ARGS\""
fi

echo ""
echo "=== Optional Optimizations ==="
echo ""
echo "1. Advanced Memory Flags (may cause OOM on some systems)"
echo "   --cuda-malloc --cuda-stream --pin-shared-memory"
echo ""
echo "2. Fast Precision Modes"
echo "   --fast-fp16  (Allows FP16 accumulation)"
echo "   --fast-fp8   (For FLUX/FP8 models)"
echo ""
echo "3. Attention Mechanisms (install first with scripts)"
echo "   --sage   (SageAttention - fastest, install with install-sage.sh)"
echo "   --flash  (FlashAttention - fast, install with install-flash.sh)"
echo ""

read -p "Install optional attention mechanisms? (s=sage, f=flash, n=no): " INSTALL_ATTN

case "$INSTALL_ATTN" in
    s|S)
        bash /app/scripts/install-sage.sh
        ;;
    f|F)
        bash /app/scripts/install-flash.sh
        ;;
    *)
        echo "Skipping optional installations"
        ;;
esac

echo ""
echo "=== Configuration Complete ==="
echo ""
echo "To start WebUI with current settings:"
echo "  cd /app"
echo "  source venv/bin/activate"
echo "  python launch.py \$COMMANDLINE_ARGS"
echo ""
