#!/bin/bash
# AWS EC2 User Data Script for DevMetrics Dashboard
# This script runs automatically when the EC2 instance starts

set -e

# Variables
DOMAIN_NAME="${domain_name}"
APP_DIR="/opt/devmetrics"
REPO_URL="https://github.com/yourusername/devmetrics-dashboard.git"

# Log everything
exec > >(tee /var/log/user-data.log|logger -t user-data -s 2>/dev/console) 2>&1

echo "🚀 Starting DevMetrics Dashboard setup on EC2..."

# Update system
apt-get update && apt-get upgrade -y

# Install essential packages
apt-get install -y \
    curl \
    wget \
    git \
    unzip \
    software-properties-common \
    apt-transport-https \
    ca-certificates \
    gnupg \
    lsb-release

# Install Docker
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | gpg --dearmor -o /usr/share/keyrings/docker-archive-keyring.gpg
echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/docker-archive-keyring.gpg] https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable" | tee /etc/apt/sources.list.d/docker.list > /dev/null
apt-get update
apt-get install -y docker-ce docker-ce-cli containerd.io

# Install Docker Compose
curl -L "https://github.com/docker/compose/releases/download/v2.20.0/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
chmod +x /usr/local/bin/docker-compose

# Start Docker service
systemctl start docker
systemctl enable docker

# Install Nginx
apt-get install -y nginx

# Install Certbot for SSL
apt-get install -y certbot python3-certbot-nginx

# Create application directory
mkdir -p $APP_DIR
cd $APP_DIR

# Clone repository (you'll need to replace this with your actual repo)
# For demo purposes, we'll create the files directly
cat > docker-compose.prod.yml << 'EOF'
version: '3.8'
services:
  devmetrics-dashboard:
    image: devmetrics:latest
    ports:
      - "8000:8000"
    environment:
      - ENV=production
    restart: unless-stopped
EOF

# Create a simple deployment script
cat > deploy.sh << 'EOF'
#!/bin/bash
echo "Deploying DevMetrics Dashboard..."
docker-compose -f docker-compose.prod.yml up -d
EOF

chmod +x deploy.sh

# Configure Nginx
cat > /etc/nginx/sites-available/devmetrics << 'EOF'
server {
    listen 80;
    server_name _;
    
    location /api/ {
        proxy_pass http://127.0.0.1:8000;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }
    
    location / {
        proxy_pass http://127.0.0.1:8000;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }
}
EOF

# Enable the site
ln -sf /etc/nginx/sites-available/devmetrics /etc/nginx/sites-enabled/
rm -f /etc/nginx/sites-enabled/default

# Test and restart Nginx
nginx -t && systemctl restart nginx
systemctl enable nginx

# Configure firewall
ufw allow 22/tcp
ufw allow 80/tcp
ufw allow 443/tcp
ufw allow 8000/tcp
ufw --force enable

# Create a status check script
cat > /home/ubuntu/check-status.sh << 'EOF'
#!/bin/bash
echo "=== DevMetrics Dashboard Status ==="
echo "Docker containers:"
docker ps
echo ""
echo "Nginx status:"
systemctl status nginx --no-pager
echo ""
echo "Application health:"
curl -s http://localhost:8000/api/health || echo "Application not responding"
EOF

chmod +x /home/ubuntu/check-status.sh
chown ubuntu:ubuntu /home/ubuntu/check-status.sh

echo "✅ EC2 setup complete!"
echo "Instance is ready for DevMetrics Dashboard deployment"
