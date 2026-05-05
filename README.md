# Nginx Installation Script

This directory contains a bash script to quickly install and configure Nginx as a basic HTTP server on Ubuntu/Debian-based systems.

## What this script does
1. Updates the system's package list (`apt update`).
2. Installs the `nginx` package.
3. Configures the Uncomplicated Firewall (UFW) to allow HTTP traffic (Port 80) using the 'Nginx HTTP' profile.
4. Enables Nginx to start on boot and starts the service immediately.
5. Creates a basic `index.html` landing page in `/var/www/html/` to verify the server is working.
6. Prints the public IP address where you can access the server.

## Prerequisites
- An Ubuntu or Debian-based Linux distribution.
- `sudo` privileges to install packages and modify system configurations.
- `curl` installed to fetch the public IP address at the end of the script.

## Usage

1. Make the script executable:
   ```bash
   chmod +x install-nginx.sh
   ```

2. Run the script (it will prompt for your sudo password if needed):
   ```bash
   ./install-nginx.sh
   ```

## Verification

After the script completes successfully, it will output a message containing your server's public IP address. Open a web browser and navigate to the provided URL (e.g., `http://YOUR_SERVER_IP`) to see the success landing page.
