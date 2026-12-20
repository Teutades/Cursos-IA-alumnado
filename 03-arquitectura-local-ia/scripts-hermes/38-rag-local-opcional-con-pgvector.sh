curl -s http://127.0.0.1:11434/api/embed -d '{
  "model":"nomic-embed-text",
  "input":"horario de apertura y devoluciones"}' | jq '.embeddings[0] | length'
