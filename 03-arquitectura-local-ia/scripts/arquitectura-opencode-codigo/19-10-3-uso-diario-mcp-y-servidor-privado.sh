sudo -iu operador bash <<'EOS'
cd /srv/proyecto
opencode                 # TUI interactiva
opencode run "Revisa flujos/ y dime que webhook no valida firma"
opencode run --agent revisor "Revisa el ultimo commit"
EOS
