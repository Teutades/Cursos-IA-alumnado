sudo -iu operador bash <<'EOS'
curl -fsSL https://opencode.ai/install -o /tmp/install-opencode.sh
less /tmp/install-opencode.sh   # revisa antes de ejecutar
bash /tmp/install-opencode.sh
export PATH="$HOME/.opencode/bin:$PATH"
opencode --version
EOS
# Alternativa con npm si prefieres fijar versión:
# sudo -iu operador npm install -g opencode-ai
