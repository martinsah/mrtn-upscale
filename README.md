# MRTN Upscale Docker Container

A Docker container for AI-powered video upscaling using ComfyUI-SeedVR2_VideoUpscaler, built on PyTorch with CUDA support.

## Features

- **PyTorch 2.6.0** with CUDA 12.6 support
- **ComfyUI-SeedVR2_VideoUpscaler** pre-installed
- **JupyterLab** for interactive development
- **OpenCV** and computer vision libraries
- **GPU acceleration** support
- **Pre-configured environment** for upscaling workflows

## Quick Start

### Prerequisites

- Docker with GPU support (NVIDIA Container Toolkit)
- NVIDIA GPU with CUDA support
- At least 8GB of available RAM

### Running the Container

```bash
# Build the image
DOCKER_BUILDKIT=1 sudo docker build -t mrtn-upscale .

# Run with GPU support
sudo docker run --gpus all --privileged -p 8888:8888 mrtn-upscale
```

### Access JupyterLab

1. Open your browser to `http://localhost:8888/lab`
2. Copy the access token from the container logs
3. Paste the token when prompted
4. Start coding!

## Usage Examples

### Basic Video Upscaling

```python
import torch
from seedvr2 import VideoUpscaler

# Check GPU availability
print(f"CUDA available: {torch.cuda.is_available()}")
print(f"GPU count: {torch.cuda.device_count()}")

# Initialize upscaler
upscaler = VideoUpscaler()

# Process video
input_video = "input.mp4"
output_video = "upscaled.mp4"
upscaler.process_video(input_video, output_video)
```

### Interactive Development

The container includes JupyterLab with all necessary libraries:

- `opencv-python` - Computer vision
- `pillow` - Image processing
- `numpy` - Numerical computing
- `scipy` - Scientific computing
- `matplotlib` - Plotting
- `tqdm` - Progress bars
- `requests` - HTTP requests

## Container Details

### Base Image
- `pytorch/pytorch:2.8.0-cuda12.9-cudnn9-runtime`

### Installed Packages
- PyTorch 2.6.0 with CUDA 12.6
- OpenCV 4.12.0
- JupyterLab
- ComfyUI-SeedVR2_VideoUpscaler
- Additional Python packages for upscaling

### Ports
- `8888` - JupyterLab web interface
- `8000` - Additional web services (if needed)

### Volumes
Mount your data directory for persistent storage:

```bash
sudo docker run --gpus all --privileged -p 8888:8888 \
  -v /path/to/your/data:/app/data \
  mrtn-upscale
```

## Development

### Building from Source

```bash
# Clone the repository
git clone <repository-url>
cd mrtn-upscale

# Build with BuildKit for better caching
DOCKER_BUILDKIT=1 sudo docker build -t mrtn-upscale .
```

### Customizing the Container

The Dockerfile is structured for easy modification:

1. **System dependencies** - Add packages in the `apt-get install` section
2. **Python packages** - Add packages in the `pip install` section
3. **ComfyUI setup** - Modify the ComfyUI installation section
4. **Startup script** - Customize `start.sh` for different behaviors

### Cache Optimization

The container uses Docker BuildKit cache mounts for faster rebuilds:

- Pip packages are cached in `/cache/pip`
- System packages are cached in `/var/cache/apt`
- Rebuilds only download new or updated packages

## Troubleshooting

### GPU Not Detected

```bash
# Check if NVIDIA Container Toolkit is installed
nvidia-docker --version

# Install if missing
sudo apt install nvidia-docker2
sudo systemctl restart docker
```

### Permission Issues

```bash
# Run with proper permissions
sudo docker run --gpus all --privileged --user root -p 8888:8888 mrtn-upscale
```

### Memory Issues

```bash
# Limit memory usage
sudo docker run --gpus all --privileged -p 8888:8888 \
  --memory=8g --memory-swap=16g \
  mrtn-upscale
```

### Check Container Logs

```bash
# View container logs
sudo docker logs <container_id>

# Follow logs in real-time
sudo docker logs -f <container_id>
```

## Performance Tips

1. **Use GPU**: Always run with `--gpus all` for GPU acceleration
2. **Memory**: Allocate sufficient RAM (8GB+ recommended)
3. **Storage**: Use SSD storage for better I/O performance
4. **Caching**: Rebuild with `DOCKER_BUILDKIT=1` for faster builds

## Security Notes

- The container runs as a non-root user (`upscaler`)
- JupyterLab uses token-based authentication
- No password authentication is enabled by default
- For production use, consider enabling additional security measures

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test the container
5. Submit a pull request

## License

[Add your license information here]

## Support

For issues and questions:
- Check the troubleshooting section
- Review the container logs
- Open an issue in the repository

## Changelog

### v1.0.0
- Initial release
- PyTorch 2.6.0 with CUDA support
- ComfyUI-SeedVR2_VideoUpscaler integration
- JupyterLab with token authentication
- Optimized Docker build with caching
