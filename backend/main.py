from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from fastapi.staticfiles import StaticFiles
from fastapi.responses import FileResponse
import uvicorn
from datetime import datetime, timedelta
import random
import os

app = FastAPI(title="DevMetrics Dashboard", version="1.0.0")

# Enable CORS for React frontend
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# Sample data generators
def generate_build_metrics():
    """Generate sample build success metrics"""
    dates = [(datetime.now() - timedelta(days=i)).strftime("%Y-%m-%d") for i in range(30, 0, -1)]
    return {
        "dates": dates,
        "success_rate": [random.randint(85, 100) for _ in dates],
        "total_builds": [random.randint(10, 50) for _ in dates]
    }

def generate_test_coverage():
    """Generate sample test coverage metrics"""
    return {
        "overall_coverage": random.randint(75, 95),
        "components": [
            {"name": "Frontend", "coverage": random.randint(80, 95)},
            {"name": "Backend API", "coverage": random.randint(85, 98)},
            {"name": "Database", "coverage": random.randint(70, 90)},
            {"name": "Utils", "coverage": random.randint(90, 100)}
        ]
    }

def generate_runtime_metrics():
    """Generate sample runtime performance metrics"""
    hours = [f"{i:02d}:00" for i in range(24)]
    return {
        "response_times": {
            "hours": hours,
            "avg_response_time": [random.randint(50, 300) for _ in hours]
        },
        "error_rates": {
            "hours": hours,
            "error_rate": [random.uniform(0, 5) for _ in hours]
        }
    }

@app.get("/")
async def read_root():
    return {"message": "DevMetrics Dashboard API", "version": "1.0.0"}

@app.get("/api/metrics/builds")
async def get_build_metrics():
    """Get build success metrics"""
    return generate_build_metrics()

@app.get("/api/metrics/coverage")
async def get_test_coverage():
    """Get test coverage metrics"""
    return generate_test_coverage()

@app.get("/api/metrics/runtime")
async def get_runtime_metrics():
    """Get runtime performance metrics"""
    return generate_runtime_metrics()

@app.get("/api/health")
async def health_check():
    """Health check endpoint"""
    return {"status": "healthy", "timestamp": datetime.now().isoformat()}

# Serve React frontend (only if build directory exists)
if os.path.exists("frontend/build/static"):
    app.mount("/static", StaticFiles(directory="frontend/build/static"), name="static")
    
    @app.get("/{full_path:path}")
    async def serve_react_app(full_path: str):
        """Serve React app for all routes"""
        if os.path.exists("frontend/build/index.html"):
            return FileResponse("frontend/build/index.html")
        return {"message": "Frontend not built. Run 'npm run build' in frontend directory."}

if __name__ == "__main__":
    uvicorn.run(app, host="0.0.0.0", port=8002)
