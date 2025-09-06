# Use PyTorch base image with CUDA support
FROM pytorch/pytorch:2.8.0-cuda12.9-cudnn9-runtime

# Set working directory
WORKDIR /app

# Set environment variables
ENV PYTHONUNBUFFERED=1
ENV CUDA_VISIBLE_DEVICES=0
ENV PIP_CACHE_DIR=/root/.cache/pip

# Install system dependencies
RUN apt-get update && apt-get install -y \
    git \
    wget \
    curl \
    nano \
    nvtop \
    libgl1-mesa-glx \
    libglib2.0-0 \
    libsm6 \
    libxext6 \
    libxrender-dev \
    libgomp1 \
    && rm -rf /var/lib/apt/lists/*

# Create shared cache directory
RUN mkdir -p /cache/pip 
RUN git clone https://github.com/numz/ComfyUI-SeedVR2_VideoUpscaler seedvr2

# Install Python packages commonly used for upscaling
RUN --mount=type=cache,target=/cache/pip \
    PIP_CACHE_DIR=/cache/pip && \
    pip install \
    opencv-python \
    pillow \
    numpy \
    scipy \
    matplotlib \
    tqdm \
    requests \
    uv \
    jupyterlab

# Install PyTorch with CUDA support
#RUN --mount=type=cache,target=/cache/pip \
 #   PIP_CACHE_DIR=/cache/pip
    # && \
    #pip install torch==2.6.0 torchvision==0.21.0 torchaudio==2.6.0 --index-url https://download.pytorch.org/whl/cu126

# Install ComfyUI requirements
RUN --mount=type=cache,target=/cache/pip \
    PIP_CACHE_DIR=/cache/pip && \
    cd seedvr2 && \
    pip install -r requirements.txt

# Create a non-root user
RUN useradd -m -u 1000 upscaler && \
    chown -R upscaler:upscaler /app

# Copy startup script
COPY start.sh /app/start.sh
RUN chmod +x /app/start.sh && \
    chown upscaler:upscaler /app/start.sh

# Switch to non-root user
USER upscaler

# Default command - start JupyterLab
CMD ["/app/start.sh"]

# Expose ports (if needed for web interface)
EXPOSE 8000 8888

