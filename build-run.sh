#!/bin/bash

DOCKER_BUILDKIT=1 sudo docker build --progress=plain -t mrtn-upscale .


sudo docker run --runtime=nvidia --gpus all --privileged \
        --user root --rm \
        -p 8888:8888 \
        -v /home/martin/bdata/runpod:/workspace \
        -v /home/martin/bdata/ComfyUI/models:/models \
        -d mrtn-upscale
        # -it mrtn-upscale /bin/bash

# uv run inference_cli.py --video_path "/workspace/R3486.mp4" --resolution 600 --batch_size 1 --model seedvr2_ema_3b_fp8_e4m3fn.safetensors --model_dir /models/SEEDVR2 --load_cap 1 --output /workspace --output_format png --preserve_vram
