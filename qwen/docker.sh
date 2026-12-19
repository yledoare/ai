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

if [ "$1" = "cpu" ] || [ "$1" = "" ]
then
  echo $COMPOSE up -d llama-server-cpu
  $COMPOSE up -d llama-server-cpu
  sleep 5
  #curl -fsS http://localhost:8080/health
  test-completion
  $COMPOSE stop llama-server-cpu
fi

if [ "$1" = "vulkan" ]
then
  $COMPOSE up -d llama-server-vulkan
  sleep 5
  test-completion
  $COMPOSE stop llama-server-vulkan
fi

if [ "$1" = "nvidia" ]
then
  $COMPOSE up -d llama-server-nvidia
  sleep 5
  test-completion
  $COMPOSE stop llama-server-nvidia
fi

if [ "$1" = "test" ]
then
  $COMPOSE up -d test
  sleep 5
  $COMPOSE stop test
fi
