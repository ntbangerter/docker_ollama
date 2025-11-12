#!/bin/bash

set -e

ollama serve &

sleep 5

MODELS=("gemma3:270m" "embeddinggemma:300m")

echo "Checking for models..."
for model in "${MODELS[@]}"; do
    if ollama list | grep -q "$model"; then
        echo "Model already pulled: $model"
    else
	echo "Pulling model: $model"
        ollama pull "$model"
    fi
done

wait
