FROM nvidia/cuda:13.1.1-cudnn-runtime-ubuntu24.04

# Prevents interactive prompts during package installation
ENV DEBIAN_FRONTEND=noninteractive

# Install system dependencies including ffmpeg and netcat-openbsd for QuickPod
RUN apt-get update && apt-get install -y \
    software-properties-common \
    git \
    wget \
    curl \
    ffmpeg \
    netcat-openbsd \
    libgl1 \
    libglib2.0-0 \
    libsm6 \
    libxext6 \
    libxrender-dev \
    libgomp1 \
    && add-apt-repository ppa:deadsnakes/ppa \
    && apt-get update \
    && apt-get install -y python3.11 python3.11-venv python3.11-dev python3-pip \
    && rm -rf /var/lib/apt/lists/*

# Set Python 3.11 as default
RUN update-alternatives --install /usr/bin/python3 python3 /usr/bin/python3.11 1 && \
    update-alternatives --install /usr/bin/python python /usr/bin/python3.11 1

# Set working directory
WORKDIR /app

# Clone the repository (neo branch)
RUN git clone https://github.com/Haoming02/sd-webui-forge-classic . --branch neo

# Create and activate virtual environment with Python 3.11
RUN python3.11 -m venv venv
ENV PATH="/app/venv/bin:$PATH"

# Upgrade pip first
RUN pip install --upgrade pip

# Install EXACT PyTorch version required by Forge Classic Neo
# torch==2.9.1+cu130 and xformers==0.0.33
RUN pip install torch==2.9.1 torchvision==0.24.1 torchaudio==2.9.1 --index-url https://download.pytorch.org/whl/cu130

# Install exact xformers version
RUN pip install xformers==0.0.33

# Install remaining dependencies
RUN pip install -r requirements.txt || \
    pip install -r requirements_versions.txt || \
    echo "Warning: Some requirements may have failed, continuing..."

# Create necessary directories for volumes
RUN mkdir -p /app/models/Stable-diffusion \
             /app/models/Lora \
             /app/models/VAE \
             /app/models/ESRGAN \
             /app/models/embeddings \
             /app/outputs \
             /app/extensions \
             /app/config

# Copy runtime configuration scripts
COPY scripts/ /app/scripts/
RUN chmod +x /app/scripts/*.sh

# Expose multiple ports for QuickPod flexibility
EXPOSE 7860 7861 7862 7863 7864

# Set environment variables for CUDA optimization
ENV CUDA_HOME=/usr/local/cuda-13.1
ENV PATH="${CUDA_HOME}/bin:${PATH}"
ENV LD_LIBRARY_PATH="${CUDA_HOME}/lib64:${LD_LIBRARY_PATH}"
ENV PYTORCH_CUDA_ALLOC_CONF=garbage_collection_threshold:0.9,max_split_size_mb:512

# Default command line args
ENV COMMANDLINE_ARGS="--listen --port 7860 --api --xformers --medvram --no-half-vae"

# Run the WebUI
CMD ["bash", "-c", "source venv/bin/activate && python launch.py ${COMMANDLINE_ARGS}"]
