from fastapi import FastAPI

app = FastAPI(title="DevOps CI/CD Demo API")

@app.get("/")
def read_root():
    return {"message": "Hello from DevOps CI/CD Pipeline!"}

@app.get("/health")
def health_check():
    return {"status": "healthy"}