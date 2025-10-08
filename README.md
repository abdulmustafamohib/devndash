# 🚀 DevMetrics Dashboard

A modern, real-time dashboard for monitoring development metrics including build success rates, test coverage, and runtime performance. Built with **FastAPI**, **React**, **Chart.js**, and **Docker**.

## ✨ Features

- **📊 Build Success Monitoring** - Track build success rates over time
- **🧪 Test Coverage Analytics** - Visualize test coverage across components  
- **⚡ Runtime Performance** - Monitor API response times and error rates
- **🔧 System Health** - Real-time system status indicators
- **📱 Responsive Design** - Works on desktop and mobile devices
- **🐳 Docker Ready** - Containerized for easy deployment

## 🛠️ Tech Stack

- **Backend**: FastAPI, Python 3.11, Uvicorn
- **Frontend**: React 18, Chart.js, Axios
- **Containerization**: Docker, Docker Compose
- **Architecture**: RESTful microservices

## 🚀 Quick Start

### Option 1: Docker (Recommended)

```bash
# Clone and navigate to project
git clone <your-repo-url>
cd DevDashboard

# Build and run with Docker Compose
docker-compose up --build

# Access the dashboard
open http://localhost:8000
```

### Option 2: Local Development

#### Prerequisites
- Python 3.11+
- Node.js 18+
- npm or yarn

#### Backend Setup
```bash
# Install Python dependencies
pip install -r requirements.txt

# Run FastAPI server
cd backend
python main.py
```

#### Frontend Setup
```bash
# Install Node dependencies
cd frontend
npm install

# Start React development server
npm start
```

The dashboard will be available at `http://localhost:3000` (development) or `http://localhost:8000` (production).

## 📊 API Endpoints

- `GET /` - Root endpoint
- `GET /api/metrics/builds` - Build success metrics
- `GET /api/metrics/coverage` - Test coverage data
- `GET /api/metrics/runtime` - Runtime performance metrics
- `GET /api/health` - Health check endpoint

## 🏗️ Project Structure

```
DevDashboard/
├── backend/
│   └── main.py              # FastAPI application
├── frontend/
│   ├── public/
│   │   └── index.html       # HTML template
│   ├── src/
│   │   ├── App.js           # Main React component
│   │   ├── App.css          # Styling
│   │   ├── index.js         # React entry point
│   │   └── index.css        # Global styles
│   └── package.json         # Node dependencies
├── Dockerfile               # Multi-stage Docker build
├── docker-compose.yml       # Docker Compose configuration
├── requirements.txt         # Python dependencies
└── README.md               # This file
```

## 🔧 Configuration

### Environment Variables
- `ENV` - Set to `production` for production builds
- `PORT` - Server port (default: 8000)

### Customization
- Modify `backend/main.py` to connect to real data sources
- Update chart configurations in `frontend/src/App.js`
- Adjust styling in `frontend/src/App.css`

## 📈 Sample Data

The dashboard currently uses generated sample data for demonstration. To connect real data sources:

1. Replace the sample data generators in `backend/main.py`
2. Add database connections or external API integrations
3. Update the data models as needed

## 🚀 Deployment

### Docker Production Deployment
```bash
# Build production image
docker build -f Dockerfile.prod -t devmetrics-dashboard .

# Run container
docker run -p 8000:8000 devmetrics-dashboard
```

### AWS EC2 Deployment 🔥

#### Quick Deploy (Manual)
```bash
# 1. Launch Ubuntu 22.04 EC2 instance (t3.micro or larger)
# 2. SSH into instance and run:
curl -fsSL https://raw.githubusercontent.com/yourusername/devmetrics/main/deploy/aws-setup.sh | bash

# 3. Clone and deploy
git clone https://github.com/yourusername/devmetrics-dashboard.git /opt/devmetrics
cd /opt/devmetrics
./deploy/deploy-to-ec2.sh your-domain.com
```

#### Infrastructure as Code (Terraform)
```bash
cd deploy/
cp terraform.tfvars.example terraform.tfvars
# Edit terraform.tfvars with your AWS settings
terraform init && terraform apply
```

#### SSL Certificate Setup
```bash
./deploy/setup-ssl.sh your-domain.com
```

**📖 Complete AWS deployment guide**: [AWS-DEPLOYMENT-GUIDE.md](deploy/AWS-DEPLOYMENT-GUIDE.md)

### Other Cloud Platforms
This application is also ready for:
- AWS ECS/Fargate
- Google Cloud Run  
- Azure Container Instances
- Kubernetes clusters

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📝 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🎯 Roadmap

- [ ] Real-time WebSocket updates
- [ ] User authentication and authorization
- [ ] Custom dashboard configurations
- [ ] Alert notifications
- [ ] Historical data persistence
- [ ] Multi-project support

---

**Built with ❤️ for better development monitoring**
