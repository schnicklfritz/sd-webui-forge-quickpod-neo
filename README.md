k# SD WebUI Forge Classic Neo - QuickPod Optimized

Docker image for [SD WebUI Forge Classic Neo](https://github.com/Haoming02/sd-webui-forge-classic) optimized for QuickPod.io deployment with CUDA 12.8 support for RTX 4070 and Blackwell GPUs.

## Features

- **CUDA 12.8** - Latest NVIDIA GPU support (RTX 4070, 5000 series)
- **Python 3.11.9** - Required by Forge Classic Neo
- **PyTorch Nightly** - CUDA 12.8 compatible builds
- **xformers** - Pre-installed for memory optimization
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

## Deployment Steps

1. **Commit all files to your repo:**

git add .github/workflows/docker-build.yml
git add Dockerfile
git add .dockerignore
git add scripts/
git add README.md
git commit -m "Add Docker build workflow and QuickPod scripts"
git push origin main

    GitHub Actions will automatically:

        Build the Docker image

        Push to Docker Hub as schnicklfritz/sd-webui-forge-quickpod-neo:latest

        Also tag as cuda12.8, sha-xxxxx, etc.

        Update Docker Hub description from your README

    Use in QuickPod:

        Docker Image: schnicklfritz/sd-webui-forge-quickpod-neo:latest

        On Start Script: bash /app/scripts/startup.sh

        Launch Mode: SSH Entry

The workflow will trigger on every push to main, and you can also manually trigger it from the Actions tab. Your secrets are already configured, so it should work immediately!
