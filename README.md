# SD WebUI Forge Classic Neo - QuickPod Optimized

Docker image for [SD WebUI Forge Classic Neo](https://github.com/Haoming02/sd-webui-forge-classic) optimized for QuickPod.io deployment with CUDA 12.8 support for RTX 4070 and Blackwell GPUs.

## Features

- **CUDA 13.0 with cuDNN
- **Python 3.11.9** - Required by Forge Classic Neo
- **PyTorch 2.9.1+cu130
- **xformers**: 0.0.33
- **QuickPod Ready** - Includes `netcat-openbsd` and proper health checks
- **Runtime Scripts** - Easy installation of optional optimizations

## Quick Start on QuickPod.io

### Docker Image

schnicklfritz/sd-webui-forge-quickpod-neo:latest

### Docker Options

--gpus all \
-e NVIDIA_VISIBLE_DEVICES=all \
-e NVIDIA_DRIVER_CAPABILITIES=all \
-p 7860:7860 \
-p 7861:7861 \
-p 7862:7862 \
-v /workspace:/workspace \
--shm-size=8gb \
-e COMMANDLINE_ARGS="--listen --port 7860 --api --xformers --medvram --no-half-vae"

On Start Script
bash /app/scripts/startup.sh

Launch Mode

    SSH Entry (Recommended for first-time setup)

    Docker Entrypoint (For auto-start)

GPU Requirements
GPU	VRAM	Recommended Args
RTX 3060	12GB	--xformers --lowvram
RTX 4070	12GB	--xformers --medvram
RTX 3090/4090	24GB	--xformers
RTX 5070+	12GB+	--xformers --medvram

Usage
Manual Start (SSH Entry Mode)

cd /app
source venv/bin/activate
python launch.py

Optional Optimizations

# Configure based on your GPU
bash /app/scripts/configure-advanced.sh

# Install SageAttention (fastest)
bash /app/scripts/install-sage.sh

# Install FlashAttention
bash /app/scripts/install-flash.sh

Storage Structure
/workspace/
├── models/
│   ├── Stable-diffusion/
│   ├── Lora/
│   ├── VAE/
│   └── ESRGAN/
├── outputs/
├── extensions/
└── config/

Build Locally
git clone https://github.com/schnicklfritz/sd-webui-forge-quickpod-neo
cd sd-webui-forge-quickpod-neo
docker build -t sd-webui-forge-quickpod-neo:local .

