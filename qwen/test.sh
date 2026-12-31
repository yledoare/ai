#docker run --gpus all -v /path/to/models:/models local/llama.cpp:full-cuda --run -m /models/7B/ggml-model-q4_0.gguf -p "Building a website can be done in 10 simple steps:" -n 512 --n-gpu-layers 1
docker run --gpus all -v models:/models ghcr.io/ggml-org/llama.cpp:light-cuda -m /models/qwen2.5-1.5b-instruct-q4_k_m.gguf -p "Building a website can be done in 10 simple steps:" -n 512 --n-gpu-layers 1
#docker run --gpus all -v /path/to/models:/models local/llama.cpp:server-cuda -m /models/7B/ggml-model-q4_0.gguf --port 8080 --host 0.0.0.0 -n 512 --n-gpu-layers 1
