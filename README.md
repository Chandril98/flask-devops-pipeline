# Flask DevOps Pipeline

A complete end-to-end DevOps project:
- Flask App → Docker → Docker Hub → AKS via Terraform
- CI/CD via GitHub Actions

## Quick Commands
```bash
# Run locally
python app.py

# Docker build & run
docker build -t flaskapp:local .
docker run --rm -p 5000:5000 flaskapp:local

# Terraform infra
cd infra
terraform init
terraform apply -auto-approve

# Deploy
kubectl apply -f k8s/
