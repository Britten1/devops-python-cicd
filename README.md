# Automated CI/CD Pipeline for Python FastAPI Microservice

![CI/CD Pipeline](https://github.com/Britten1/devops-python-cicd/actions/workflows/ci-cd.yml/badge.svg)

An end-to-end **DevOps CI/CD pipeline** built with **GitHub Actions**, **Docker**, and **Trivy** to automatically test, containerize, scan for vulnerabilities, and publish a Python FastAPI application to **GitHub Container Registry (GHCR)**.

---

## 🏗️ Architecture & Workflow

Every push or pull request to the `main` branch triggers the automated pipeline:

```text
Developer Push / PR
       │
       ▼
┌─────────────────────┐
│   1. Test Stage     │  → Set up Python 3.12, install dependencies, run Pytest
└─────────────────────┘
       │ (on push to main)
       ▼
┌─────────────────────┐
│ 2. Build & Scan     │  → Build Multi-stage Docker image & scan CVEs with Trivy
└─────────────────────┘
       │
       ▼
┌─────────────────────┐
│  3. Push to GHCR    │  → Publish tagged images (`latest` & commit SHA) to ghcr.io
└─────────────────────┘
```

## ✨ Key DevOps Features

* **Automated Testing (CI):** Runs unit tests with `pytest` on every push and pull request before any build happens.
* **Docker Multi-Stage Build:** Separates dependency installation from the final runtime image to reduce container size and attack surface.
* **Security Best Practices (DevSecOps):**
  * Runs the container as a dedicated **non-root user (`appuser`)**.
  * Scans built Docker images for `HIGH` and `CRITICAL` vulnerabilities using **Aquasecurity Trivy**.
* **Automated Image Publishing (CD):** Automatically logs in and pushes versioned images (`:<commit-sha>` and `:latest`) to **GitHub Container Registry (GHCR)**.
* **Health Check Endpoint:** Exposes `/health` for container orchestration readiness/liveness probes.

---
## 🛠️ Tech Stack

* **Application:** Python 3.12, FastAPI, Uvicorn
* **Testing:** Pytest, HTTPX
* **Containerization:** Docker (Multi-stage build, `.dockerignore`)
* **CI/CD & Registry:** GitHub Actions, GitHub Container Registry (GHCR)
* **Security:** Trivy Vulnerability Scanner

---

## 📁 Project Structure

```text
devops-python-cicd/
├── .github/workflows/
│   └── ci-cd.yml        # GitHub Actions CI/CD workflow
├── app/
│   ├── __init__.py
│   └── main.py          # FastAPI application & /health endpoint
├── tests/
│   └── test_main.py     # Unit tests (Pytest)
├── .dockerignore
├── .gitignore
├── Dockerfile           # Multi-stage Dockerfile with non-root user
└── requirements.txt
```

---

## 🚀 How to Run Locally

### Option 1: Using Python
```bash
git clone https://github.com/Britten1/devops-python-cicd.git
cd devops-python-cicd

python -m venv venv
# Windows: venv\Scripts\activate
# macOS/Linux: source venv/bin/activate

pip install -r requirements.txt
python -m pytest -v
uvicorn app.main:app --reload
```

### Option 2: Using Docker
```bash
docker build -t devops-python-cicd:local .
docker run -d -p 8000:8000 --name my-devops-app devops-python-cicd:local
```

Verify the container is running as a non-root user:
```bash
docker exec my-devops-app whoami
# Output: appuser
```

---

## 🔌 API Endpoints

| Method | Endpoint | Description |
| :--- | :--- | :--- |
| `GET` | `/` | Welcome message |
| `GET` | `/health` | Service health check |
| `GET` | `/docs` | Interactive Swagger UI documentation |

---

## 🔮 Future Improvements
* Deploy the container image automatically to a cloud platform (e.g., Render / AWS ECS).
* Add Kubernetes manifests (`Deployment`, `Service`, `HPA`) and Helm chart.
* Integrate **Prometheus** and **Grafana** for monitoring and alerting.
