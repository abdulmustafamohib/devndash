#!/bin/bash
# Setup SSL certificate for DevMetrics Dashboard
# Usage: ./setup-ssl.sh your-domain.com

set -e

DOMAIN="$1"

if [ -z "$DOMAIN" ]; then
    echo "❌ Usage: $0 <domain-name>"
    echo "Example: $0 devmetrics.yourdomain.com"
    exit 1
fi

echo "🔒 Setting up SSL certificate for $DOMAIN..."

# Obtain SSL certificate
sudo certbot --nginx -d $DOMAIN --non-interactive --agree-tos --email admin@$DOMAIN

# Test certificate renewal
sudo certbot renew --dry-run

# Setup automatic renewal
echo "0 12 * * * /usr/bin/certbot renew --quiet" | sudo crontab -

echo "✅ SSL certificate setup complete!"
echo "🌐 Your application is now available at: https://$DOMAIN"

# Test the secure connection
echo "🧪 Testing secure connection..."
curl -I https://$DOMAIN || echo "⚠️  SSL test failed - check your DNS settings"
