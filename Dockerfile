# Use CUDA-enabled PyTorch base image
FROM pytorch/pytorch:2.6.0-cuda12.6-cudnn9-runtime

# Set working directory
WORKDIR /app

# Install system dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    git \
    curl \
    build-essential \
    ripgrep \
    unzip \
    rsync \
    openjdk-21-jdk \
    && rm -rf /var/lib/apt/lists/*

# Copy requirements file
COPY requirements.txt .

# Install Python dependencies
RUN python -m pip install --upgrade pip && \
    python -m pip install --no-cache-dir -r requirements.txt && \
    python -m pip check && \
    python -c 'import torch; from importlib.metadata import version; assert torch.version.cuda == "12.8", torch.version.cuda; assert version("vllm") == "0.20.0+cu129", version("vllm")' && \
    python -c 'from transformers.models.auto.configuration_auto import CONFIG_MAPPING; required = ("mistral3", "ministral3", "gpt_oss", "qwen2", "llama"); assert all(key in CONFIG_MAPPING for key in required), "Missing model configuration"'

# Set HF Cache directory
RUN mkdir -p /app/.cache/huggingface && \
    chmod -R 777 /app/.cache/huggingface
ENV HF_HOME=/app/.cache/huggingface

# Copy project files
COPY . .
