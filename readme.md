# Example usage:

`curl http://localhost:11434/api/tags`

`curl -X POST http://localhost:11434/api/generate -d '{
  "model": "gemma3:270m",
  "prompt": "Explain Docker Compose in one paragraph",
  "stream": false
}'`

`curl http://localhost:11434/api/embed -d '{
  "model": "embeddinggemma:300m",
  "input": "Why is the sky blue?"
}'`
