
#!/bin/bash

# AWS EC2 Apache Website Deployment
# Operating System: Amazon Linux 2023

set -e

echo "======================================"
echo "Starting Apache Website Deployment"
echo "======================================"

# Update system packages
echo "[1/4] Updating system packages..."
sudo dnf update -y

# Install Apache
echo "[2/4] Installing Apache..."
sudo dnf install httpd -y

# Start and enable Apache
echo "[3/4] Starting Apache service..."
sudo systemctl enable --now httpd

# Deploy homepage
echo "[4/4] Creating website homepage..."
echo '<h1>Hello from my AWS EC2 server!</h1>' | sudo tee /var/www/html/index.html > /dev/null

# Verify Apache service
if systemctl is-active --quiet httpd; then
    echo "SUCCESS: Apache is running."
else
    echo "ERROR: Apache failed to start."
    exit 1
fi

echo "======================================"
echo "Deployment completed successfully!"
echo "======================================"
