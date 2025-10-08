#!/bin/bash
# Deploy DevMetrics Dashboard to AWS EC2
# Run this after aws-setup.sh

set -e

APP_DIR="/opt/devmetrics"
DOMAIN="${1:-localhost}"

echo "🚀 Deploying DevMetrics Dashboard to EC2..."

# Navigate to app directory
cd $APP_DIR

# Build and start the application
echo "🔨 Building and starting Docker containers..."
docker-compose -f docker-compose.prod.yml down || true
docker-compose -f docker-compose.prod.yml build --no-cache
docker-compose -f docker-compose.prod.yml up -d

# Wait for services to be ready
echo "⏳ Waiting for services to start..."
sleep 30

# Check if services are running
if docker-compose -f docker-compose.prod.yml ps | grep -q "Up"; then
    echo "✅ Services are running!"
else
    echo "❌ Services failed to start. Check logs:"
    docker-compose -f docker-compose.prod.yml logs
    exit 1
fi

# Configure Nginx
echo "🔧 Configuring Nginx..."
sudo cp deploy/nginx.conf /etc/nginx/sites-available/devmetrics
sudo ln -sf /etc/nginx/sites-available/devmetrics /etc/nginx/sites-enabled/
sudo rm -f /etc/nginx/sites-enabled/default

# Test Nginx configuration
sudo nginx -t

# Restart Nginx
sudo systemctl restart nginx
sudo systemctl enable nginx

# Configure firewall
echo "🔥 Configuring firewall..."
sudo ufw allow 22/tcp
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp
sudo ufw --force enable

echo "✅ Deployment complete!"
echo "🌐 Application is available at: http://$DOMAIN"
echo "📊 API endpoints:"
echo "  - http://$DOMAIN/api/health"
echo "  - http://$DOMAIN/api/metrics/builds"
echo "  - http://$DOMAIN/api/metrics/coverage"
echo "  - http://$DOMAIN/api/metrics/runtime"
echo ""
echo "🔒 To enable HTTPS, run: ./deploy/setup-ssl.sh your-domain.com"
