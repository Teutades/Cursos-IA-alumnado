curl -fsSL https://ollama.com/install.sh | sh
ollama --version
systemctl status ollama --no-pager
ollama pull qwen3.5:9b
# Opcional si hay memoria: portero y embeddings
ollama pull qwen3.5:4b
ollama list
