#!/bin/bash

# Update package lists
sudo apt update

# Install Nginx
sudo apt install -y nginx

# Adjust Firewall to allow only HTTP (Port 80)
# 'Nginx HTTP' profile opens port 80 and keeps 443 closed
sudo ufw allow 'Nginx HTTP'

# Ensure Nginx starts on boot and is currently running
sudo systemctl enable nginx
sudo systemctl start nginx

# Create a basic landing page to verify it's working
echo "<h1>Success! HTTP server is running.</h1>" | sudo tee /var/www/html/index.html

# Display status
echo "-----------------------------------------------"
echo "Nginx has been installed and configured for HTTP."
echo "Access your server at: http://$(curl -s ifconfig.me)"
echo "-----------------------------------------------"