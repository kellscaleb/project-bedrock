# PROJECT BEDROCK
## Infrastructure Automation and Microservices Deployment

cat > README.md <<'EOF'
# PROJECT BEDROCK
## Infrastructure Automation and Microservices Deployment

### 1. Introduction
Project Bedrock is a DevOps infrastructure automation project designed to establish the cloud infrastructure for a containerised microservices application using Terraform, AWS, Kubernetes and Helm.

### 2. Project Objectives
- Automate infrastructure provisioning using Terraform.
- Establish a secure VPC with public and private subnets.
- Create 11 Amazon ECR repositories.
- Provision Redis caching infrastructure.
- Define an Amazon EKS Kubernetes cluster.
- Configure IAM users, roles and GitHub Actions OIDC.
- Establish a monthly AWS budget alert.
- Prepare Kubernetes application deployment and monitoring.

### 3. Technology Stack

| Technology | Purpose |
|---|---|
| Terraform | Infrastructure as Code |
| AWS | Cloud infrastructure |
| AWS Emulator | Local infrastructure rehearsal |
| Amazon VPC | Network infrastructure |
| Amazon ECR | Container image repositories |
| Amazon EKS | Kubernetes cluster |
| Redis | Application caching |
| IAM | Identity and access management |
| GitHub Actions OIDC | CI/CD authentication |
| Kubernetes | Container orchestration |
| Helm | Kubernetes package management |
| Prometheus | Monitoring |
| Grafana | Monitoring dashboards |
| Git/GitHub | Version control |

### 4. Repository Structure

```text
project-bedrock/
├── terraform/
│   ├── environments/
│   │   ├── emulator/
│   │   └── production/
│   └── modules/
│       ├── networking/
│       ├── ecr/
│       ├── redis/
│       ├── eks/
│       ├── iam/
│       └── budget/
├── helm/
├── k8s/
├── monitoring/
├── evidence/
└── README.md
