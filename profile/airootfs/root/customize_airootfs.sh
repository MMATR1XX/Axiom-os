#!/usr/bin/env bash
set -e
systemctl enable sddm NetworkManager ananicy-cpp scx_lavd zram-generator
systemctl enable axiom-firstboot.service

# theme into skel so every created user gets it
mkdir -p /etc/skel/.config
cat > /etc/skel/.config/axiom-firstrun <<'EOF'
1
EOF
chmod 755 /etc/skel/.config/axiom-firstrun

# pre-create frame-gen dir
mkdir -p /usr/lib/lsfg-vk

# calamares needs this or it refuses to launch
mkdir -p /etc/calamares
