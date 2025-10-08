# 🚀 AWS EC2 Deployment Guide
## DevMetrics Dashboard

This guide covers deploying the DevMetrics Dashboard to AWS EC2 with production-ready configuration.

## 📋 Prerequisites

- AWS Account with EC2 access
- AWS CLI configured (`aws configure`)
- SSH key pair created in AWS
- Domain name (optional, for SSL)
- Terraform installed (for infrastructure as code)

## 🏗️ Deployment Options

### Option 1: Quick Manual Deployment

#### Step 1: Launch EC2 Instance
```bash
# Launch Ubuntu 22.04 LTS instance
# Instance type: t3.micro (free tier) or t3.small (recommended)
# Security group: Allow ports 22, 80, 443, 8000
# Key pair: Your existing key pair
```

#### Step 2: Connect and Setup
```bash
# SSH into your instance
ssh -i your-key.pem ubuntu@your-ec2-ip

# Run the setup script
curl -fsSL https://raw.githubusercontent.com/yourusername/devmetrics/main/deploy/aws-setup.sh | bash

# Logout and login again to apply docker group changes
exit
ssh -i your-key.pem ubuntu@your-ec2-ip
```

#### Step 3: Deploy Application
```bash
# Clone your repository
git clone https://github.com/yourusername/devmetrics-dashboard.git /opt/devmetrics
cd /opt/devmetrics

# Deploy the application
./deploy/deploy-to-ec2.sh your-domain.com
```

### Option 2: Terraform Infrastructure as Code

#### Step 1: Configure Terraform
```bash
cd deploy/
cp terraform.tfvars.example terraform.tfvars
# Edit terraform.tfvars with your settings
```

#### Step 2: Deploy Infrastructure
```bash
terraform init
terraform plan
terraform apply
```

#### Step 3: Get Connection Info
```bash
terraform output ssh_command
terraform output application_url
```

## 🔧 Configuration Files

### Production Docker Compose
- `docker-compose.prod.yml` - Production container configuration
- `Dockerfile.prod` - Optimized production build

### Nginx Configuration
- `deploy/nginx.conf` - Reverse proxy with security headers
- Rate limiting and SSL termination
- Static file caching

### SSL Setup (Optional)
```bash
# After deployment, setup SSL certificate
./deploy/setup-ssl.sh your-domain.com
```

## 📊 Monitoring and Maintenance

### Health Checks
```bash
# Check application status
curl http://your-ec2-ip/api/health

# Check all services
./check-status.sh
```

### View Logs
```bash
# Application logs
docker-compose -f docker-compose.prod.yml logs -f

# Nginx logs
sudo tail -f /var/log/nginx/devmetrics_access.log
sudo tail -f /var/log/nginx/devmetrics_error.log
```

### Update Deployment
```bash
# Pull latest changes
git pull origin main

# Rebuild and restart
docker-compose -f docker-compose.prod.yml down
docker-compose -f docker-compose.prod.yml up --build -d
```

## 🔒 Security Best Practices

### Firewall Configuration
- Only necessary ports open (22, 80, 443)
- SSH key-based authentication
- Regular security updates

### Application Security
- Non-root container user
- Security headers in Nginx
- Rate limiting enabled
- SSL/TLS encryption

### Monitoring
- Health check endpoints
- Nginx access/error logs
- Container resource monitoring

## 💰 Cost Optimization

### Instance Sizing
- **t3.micro**: Free tier, good for demos
- **t3.small**: Recommended for light production
- **t3.medium**: For higher traffic

### Storage
- 20GB GP3 EBS volume (encrypted)
- Regular snapshots for backups

## 🚀 Scaling Options

### Horizontal Scaling
- Application Load Balancer
- Multiple EC2 instances
- Auto Scaling Groups

### Vertical Scaling
- Upgrade instance type
- Increase EBS volume size

## 📈 Performance Tuning

### Application Optimizations
- Redis caching (included in docker-compose.prod.yml)
- Database connection pooling
- Static file CDN

### Infrastructure Optimizations
- CloudFront CDN
- RDS for persistent data
- ElastiCache for session storage

## 🔍 Troubleshooting

### Common Issues

#### Application Not Starting
```bash
# Check container logs
docker-compose -f docker-compose.prod.yml logs

# Check port availability
netstat -tlnp | grep :8000
```

#### Nginx Configuration Issues
```bash
# Test nginx config
sudo nginx -t

# Restart nginx
sudo systemctl restart nginx
```

#### SSL Certificate Issues
```bash
# Check certificate status
sudo certbot certificates

# Renew certificates
sudo certbot renew
```

## 📞 Support

For deployment issues:
1. Check the logs first
2. Verify security group settings
3. Ensure domain DNS points to EC2 IP
4. Test API endpoints directly

## 🎯 Demo URLs

After successful deployment, your dashboard will be available at:

- **Main Dashboard**: `http://your-ec2-ip` or `https://your-domain.com`
- **API Health**: `http://your-ec2-ip/api/health`
- **Build Metrics**: `http://your-ec2-ip/api/metrics/builds`
- **Test Coverage**: `http://your-ec2-ip/api/metrics/coverage`
- **Runtime Metrics**: `http://your-ec2-ip/api/metrics/runtime`

---

**🎉 Your DevMetrics Dashboard is now production-ready on AWS EC2!**
