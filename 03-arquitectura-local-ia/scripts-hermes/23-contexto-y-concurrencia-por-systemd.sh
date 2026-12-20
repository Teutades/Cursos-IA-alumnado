sudo systemctl restart ollama
curl -s http://127.0.0.1:11434/api/tags | jq '.models[].name'
curl -s http://127.0.0.1:11434/api/chat -d '{
  "model":"qwen3.5:9b","stream":false,
  "messages":[{"role":"user","content":"Responde solo: OK"}],
  "options":{"temperature":0,"num_ctx":8192}}' | jq -r '.message.content'
ollama ps
