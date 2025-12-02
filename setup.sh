#!/bin/bash
# Project: Hardened Web Server (Week 1)
# Author: [Your Name]
# Description: Automates Nginx installation, Firewall setup, and SSH Hardening.

echo "--- STARTING SETUP ---"

# 1. Update OS and Install Nginx
echo "--- Installing Web Server ---"
sudo apt update -y
sudo apt install nginx -y

# 2. Configure Firewall (UFW)
echo "--- Configuring Firewall ---"
# Always allow SSH first to avoid lockout!
sudo ufw allow ssh
sudo ufw allow http
echo "y" | sudo ufw enable

# 3. Deploy Custom Website
echo "--- Deploying Website ---"
sudo bash -c 'cat > /var/www/html/index.html <<EOF
<!DOCTYPE html>
<html>
<head>
    <title>Project 1: Secure Server</title>
    <style>
        body { background-color: #1a1a1a; color: #00ff00; font-family: monospace; padding: 20px; }
        h1 { border-bottom: 1px solid #00ff00; }
    </style>
</head>
<body>
    <h1>SYSTEM STATUS: SECURE</h1>
    <p>Host: Ubuntu Server</p>
    <p>Firewall: ACTIVE (Ports 22, 80 ONLY)</p>
    <p>Root Login: DISABLED</p>
    <p>Deployed via: Bash Script</p>
</body>
</html>
EOF'

# 4. Harden SSH Security
echo "--- Hardening Security ---"
sudo sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin no/' /etc/ssh/sshd_config
sudo sed -i 's/PermitRootLogin yes/PermitRootLogin no/' /etc/ssh/sshd_config

# 5. Restart Services
sudo systemctl restart ssh
sudo systemctl restart nginx

echo "--- SETUP COMPLETE. Visit http://localhost to verify. ---"