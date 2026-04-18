# DevOps Platform: EKS + CI/CD + Observability

Production-grade sample DevOps platform demonstrating:

- **AWS EKS** infrastructure via Terraform
- **Node.js** sample application
- **Docker** containerization
- **Jenkins** CI/CD pipeline
- **Kubernetes** deployment with probes and HPA
- **Prometheus + Grafana + Alertmanager** observability
- **GitHub-ready structure** with scripts and documentation

## Architecture

```text
Developer -> GitHub -> Jenkins -> Docker Build -> ECR/Docker Registry -> EKS
                                                              |
                                                              v
                                                 Prometheus + Grafana + Alertmanager
                                                              |
                                                              v
                                                          SNS / Slack
```

## Repository Structure

```text
devops-platform-eks-cicd-observability/
├── app/
├── docker/
├── jenkins/
├── k8s/
├── monitoring/
├── scripts/
├── terraform/
└── README.md
```

## Features

- Kubernetes deployment with:
  - rolling updates
  - readiness and liveness probes
  - resource requests/limits
  - horizontal pod autoscaling
- Jenkins pipeline with:
  - checkout
  - install
  - test
  - Docker build
  - image push
  - Kubernetes deployment
- Terraform templates for:
  - VPC
  - IAM
  - EKS cluster
  - node group

## Metrics You Can Claim After Running

Use these only after validating in your environment:

- Infrastructure provisioning completed in **10–15 minutes**
- Deployment cycle reduced from **30+ minutes to under 5 minutes**
- Auto-scaling responded within **60–90 seconds** under CPU pressure
- Monitoring alerts visible within **15–30 seconds**
- Zero-downtime rolling deployments for application updates

## Quick Start

### 1. Build and run locally
```bash
cd app
npm install
npm start
```

### 2. Build Docker image
```bash
docker build -f docker/Dockerfile -t your-dockerhub-user/devops-app:latest .
```

### 3. Provision infrastructure
```bash
cd terraform
terraform init
terraform plan
terraform apply
```

### 4. Deploy to Kubernetes
```bash
kubectl apply -f k8s/
```

### 5. Install monitoring stack
```bash
kubectl apply -f monitoring/
```

