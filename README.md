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

## Customization

Before using in a real environment, update:

- Docker registry image names
- AWS account settings
- VPC/subnet values
- Slack/SNS webhook or email config
- Grafana admin credentials
- Jenkins credentials IDs

## Suggested GitHub Repo Name

`devops-platform-eks-cicd-observability`

## Suggested Resume Project Entry

**Production-Grade DevOps Platform (AWS, EKS, Jenkins, Prometheus, Grafana)**  
Built a complete DevOps platform using Terraform, EKS, Docker, Jenkins, and Kubernetes. Implemented automated CI/CD, observability, alerting, HPA-based autoscaling, and zero-downtime deployment patterns.

## Screenshots To Add After Deployment

- Jenkins pipeline success screen
- Kubernetes pods and services
- Grafana dashboard
- Prometheus targets
- HPA scaling output

## Disclaimer

This repository is designed to be **portfolio-ready and easy to extend**.  
Terraform values use placeholders to keep it safe and portable. Replace them with your actual infrastructure values before deployment.
# devops-project
