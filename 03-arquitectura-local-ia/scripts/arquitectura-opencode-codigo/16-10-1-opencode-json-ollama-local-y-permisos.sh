sudo -iu operador tee /srv/proyecto/opencode.json >/dev/null <<'EOF'
{
  "$schema": "https://opencode.ai/config.json",
  "model": "ollama/codigo-local",
  "small_model": "ollama/qwen3.5:4b",
  "share": "disabled",
  "permission": {
    "edit": "ask",
    "bash": {
      "*": "ask",
      "git status*": "allow",
      "git diff*": "allow",
      "systemctl status*": "allow",
      "journalctl*": "allow",
      "rm *": "deny",
      "sudo *": "deny"
    },
    "webfetch": "ask"
  }
}
EOF
sudo -iu operador bash -c 'cd /srv/proyecto && opencode models ollama'
