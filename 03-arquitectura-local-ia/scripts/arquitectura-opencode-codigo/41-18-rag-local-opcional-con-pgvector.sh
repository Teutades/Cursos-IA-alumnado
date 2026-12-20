sudo -u postgres psql -d n8n <<'SQL'
CREATE EXTENSION IF NOT EXISTS vector;
CREATE TABLE IF NOT EXISTS documentos (
  id BIGSERIAL PRIMARY KEY,
  fuente TEXT NOT NULL,
  texto TEXT NOT NULL,
  embedding vector(768)
);
CREATE INDEX IF NOT EXISTS documentos_embedding_idx
  ON documentos USING hnsw (embedding vector_cosine_ops);
SQL
# Embedding de un fragmento con Ollama
curl -s http://127.0.0.1:11434/api/embed -d '{
  "model": "nomic-embed-text",
  "input": "search_document: Abrimos de lunes a viernes de 9 a 14."
}' | jq '.embeddings[0] | length'
