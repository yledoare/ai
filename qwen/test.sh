#!/bin/bash

COMPOSE="docker compose"
which docker-compose && COMPOSE="docker-compose"

function test-completion()
{
curl -fsS http://localhost:8080/v1/chat/completions \
  -H "Content-Type: application/json" \
  -d '{
    "model": "qwen2.5-1.5b",
    "messages": [
      {"role": "user", "content": "Extrais la distribution Linux et son gestionnaire de paquets : Sur Debian 12, on installe les paquets avec apt."}
    ],
    "temperature": 0.1,
    "response_format": {
      "type": "json_schema",
      "json_schema": {
        "name": "extraction",
        "strict": true,
        "schema": {
          "type": "object",
          "properties": {
            "distribution": { "type": "string" },
            "version": { "type": "string" },
            "gestionnaire_paquets": { "type": "string" }
          },
          "required": ["distribution", "version", "gestionnaire_paquets"]
        }
      }
    },
    "max_tokens": 120
  }'
}


install -d models

if [ ! -e models/qwen2.5-1.5b-instruct-q4_k_m.gguf ]
then
curl -L --fail -o models/qwen2.5-1.5b-instruct-q4_k_m.gguf \
  https://huggingface.co/bartowski/Qwen2.5-1.5B-Instruct-GGUF/resolve/main/Qwen2.5-1.5B-Instruct-Q4_K_M.gguf
fi

$COMPOSE up -d llama-server-cpu
sleep 5
#curl -fsS http://localhost:8080/health
test-completion
$COMPOSE stop llama-server-cpu


$COMPOSE up -d llama-server-vulkan
sleep 5
test-completion
$COMPOSE stop llama-server-vulkan

$COMPOSE up -d llama-server-nvidia
sleep 5
test-completion
$COMPOSE stop llama-server-nvidia
