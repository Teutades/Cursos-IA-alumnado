sudo apt update && sudo apt full-upgrade -y
sudo apt install -y curl wget git unzip jq ca-certificates gnupg \
  ufw fail2ban unattended-upgrades htop ncdu rsync openssl \
  build-essential pkg-config python3 python3-venv python3-pip ffmpeg sox
sudo timedatectl set-timezone Europe/Madrid
sudo hostnamectl set-hostname srv-local
# Cortafuegos: SSH, web y SIP. Ajusta el puerto SSH si lo cambiaste.
sudo ufw default deny incoming && sudo ufw default allow outgoing
sudo ufw allow 22/tcp && sudo ufw allow 80,443/tcp
sudo ufw allow 5060,5061/udp && sudo ufw allow 5061/tcp
sudo ufw allow 10000:20000/udp
sudo ufw enable && sudo ufw status verbose
# Actualizaciones de seguridad automáticas
sudo dpkg-reconfigure -plow unattended-upgrades
