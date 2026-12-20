cat >/tmp/Modelfile.voz <<'EOF'
FROM qwen3.5:4b
PARAMETER num_ctx 4096
PARAMETER num_predict 80
PARAMETER temperature 0.3
SYSTEM Eres la recepción telefónica. Responde en castellano, máximo dos frases cortas, sin listas ni markdown. Si no sabes algo, ofrece pasar con una persona. Nunca inventes precios, plazos ni disponibilidad.
EOF
ollama create voz-es -f /tmp/Modelfile.voz

cat >/tmp/Modelfile.clasifica <<'EOF'
FROM qwen3.5:2b
PARAMETER num_ctx 2048
PARAMETER temperature 0
SYSTEM Clasificas mensajes de clientes. Responde solo JSON válido con las claves intención, urgencia y resumen. Sin texto fuera del JSON.
EOF
ollama create clasifica-es -f /tmp/Modelfile.clasifica

cat >/tmp/Modelfile.codigo <<'EOF'
FROM qwen3.5:9b
PARAMETER num_ctx 32768
PARAMETER temperature 0.2
EOF
ollama create codigo-local -f /tmp/Modelfile.codigo
ollama list
