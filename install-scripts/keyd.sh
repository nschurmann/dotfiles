#!/bin/sh

yay -S --noconfirm --needed keyd
sudo systemctl enable keyd --now
sudo mkdir -p /etc/keyd/

sudo touch /etc/keyd/default.conf

sudo tee /etc/keyd/default.conf > /dev/null <<'EOF'
[ids]
*
[main]
capslock = overload(capslock, esc)
esc = compose
[capslock:C]
EOF

sudo systemctl restart keyd
