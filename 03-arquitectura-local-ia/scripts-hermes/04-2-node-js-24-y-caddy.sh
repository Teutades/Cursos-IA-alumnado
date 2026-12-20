curl -fsSL https://deb.nodesource.com/setup_24.x | sudo -E bash -
sudo apt install -y nodejs
node --version   # v24.x
npm --version
sudo apt-mark hold nodejs   # evita saltos de rama sin revisión
