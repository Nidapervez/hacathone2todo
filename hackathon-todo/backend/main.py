from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from database import create_db_and_tables
from api.auth import router as auth_router
from api.tasks import router as tasks_router
from api.chat import router as chat_router

app = FastAPI(title="Todo API", version="1.0.0")

# Configure CORS
app.add_middleware(
    CORSMiddleware,
    allow_origins=["http://localhost:3000", "http://localhost:8000"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# Create database tables on startup
@app.on_event("startup")
def on_startup():
    create_db_and_tables()

# Include routers
app.include_router(auth_router)
app.include_router(tasks_router)
app.include_router(chat_router)

@app.get("/")
def read_root():
    return {"message": "Todo API is running"}

@app.get("/api/health")
def health_check():
    """Health check endpoint for Kubernetes liveness and readiness probes"""
    return {
        "status": "healthy",
        "service": "Todo API",
        "version": "1.0.0"
    }
