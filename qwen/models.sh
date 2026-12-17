#!/bin/bash

install -d models

if [ ! -e models/qwen2.5-1.5b-instruct-q4_k_m.gguf ]
then
curl -L --fail -o models/qwen2.5-1.5b-instruct-q4_k_m.gguf \
  https://huggingface.co/bartowski/Qwen2.5-1.5B-Instruct-GGUF/resolve/main/Qwen2.5-1.5B-Instruct-Q4_K_M.gguf
fi

