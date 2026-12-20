sudo -iu operador bash <<'EOS'
cd /srv/proyecto && git init
mkdir -p flujos scripts voz docs
cat >.gitignore <<'EOF'
.env
*.env
secretos/
backups/
__pycache__/
EOF
git add .gitignore && git commit -m "inicio proyecto arquitectura local"
EOS
