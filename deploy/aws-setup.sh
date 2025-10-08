#!/bin/bash
# AWS EC2 Setup Script for DevMetrics Dashboard
# Run this script on a fresh Ubuntu EC2 instance

set -e

echo "🚀 Setting up DevMetrics Dashboard on AWS EC2..."

# Update system
sudo apt update && sudo apt upgrade -y

# Install Docker
echo "📦 Installing Docker..."
sudo apt install -y apt-transport-https ca-certificates curl software-properties-common
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo apt-key add -
sudo add-apt-repository "deb [arch=amd64] https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable"
sudo apt update
sudo apt install -y docker-ce

# Install Docker Compose
echo "📦 Installing Docker Compose..."
sudo curl -L "https://github.com/docker/compose/releases/download/v2.20.0/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
sudo chmod +x /usr/local/bin/docker-compose

# Add user to docker group
sudo usermod -aG docker $USER

# Install Node.js and npm (for local development)
echo "📦 Installing Node.js..."
curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
sudo apt install -y nodejs

# Install Python and pip
echo "📦 Installing Python..."
sudo apt install -y python3 python3-pip python3-venv

# Install Nginx (reverse proxy)
echo "📦 Installing Nginx..."
sudo apt install -y nginx

# Install certbot for SSL
echo "📦 Installing Certbot for SSL..."
sudo apt install -y certbot python3-certbot-nginx

# Create application directory
sudo mkdir -p /opt/devmetrics
sudo chown $USER:$USER /opt/devmetrics

echo "✅ AWS EC2 setup complete!"
echo "Next steps:"
echo "1. Clone your repository to /opt/devmetrics"
echo "2. Run deploy-to-ec2.sh"
echo "3. Configure domain and SSL with setup-ssl.sh"
