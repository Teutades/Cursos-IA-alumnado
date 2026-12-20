ollama pull qwen3.5:9b        # OpenCode y tareas complejas
ollama pull qwen3.5:4b        # teléfono y chat
ollama pull qwen3.5:2b        # clasificación y enrutado
ollama pull nomic-embed-text  # embeddings RAG
ollama list
# Prueba y medicion en tu máquina
time ollama run qwen3.5:4b "Responde en una frase: horario de una tienda"
ollama ps   # PROCESSOR debe decir 100% CPU
