sudo apt install -y build-essential pkg-config libedit-dev libjansson-dev \
  libsqlite3-dev uuid-dev libxml2-dev libssl-dev libsrtp2-dev \
  libcurl4-openssl-dev libsystemd-dev bzip2 patch wget curl sox
cd /usr/local/src
sudo curl -fsSLO https://downloads.asterisk.org/pub/telephony/asterisk/asterisk-22-current.tar.gz
sudo tar xzf asterisk-22-current.tar.gz
cd asterisk-22.*/
sudo contrib/scripts/install_prereq install
sudo ./configure --with-pjproject-bundled --with-jansson-bundled
sudo make menuselect.makeopts
# Asegura modulos de voz y AGI
sudo menuselect/menuselect --enable app_audiosocket --enable res_agi \
  --enable codec_opus --enable format_wav menuselect.makeopts || true
sudo make -j"$(nproc)"
sudo make install && sudo make samples && sudo make config
sudo make install-logrotate
asterisk -V
