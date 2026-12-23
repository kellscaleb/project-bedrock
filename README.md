# Project Bedrock — InnovateMart on Amazon EKS

## Architecture
![Project Bedrock Architecture](architecture.png)

Production deployment of Google's Online Boutique (`v0.10.7`) on Amazon EKS (`1.37`) in `us-east-1`, backed by Amazon ElastiCache for Redis, AWS Secrets Manager, Amazon ECR, AWS Load Balancer Controller, GitHub Actions OIDC, and `kube-prometheus-stack` monitoring.

## Prerequisites
- Terraform >= 1.11, AWS CLI v2, `kubectl`, Helm 3, Docker, `jq`
- S3 state bucket: `bedrock-tfstate-altsoebar0260296`

## Rehearsal on the AWS Emulator
1. Start the local AWS Emulator on port `9297` and export emulator credentials.
2. Create `terraform/emulator_override.tf` (gitignored) for local state.
3. Run `terraform init`, `terraform apply -var-file=emulator.tfvars`, and `terraform plan -var-file=emulator.tfvars` to verify zero drift (`evidence/emulator-apply.txt`, `evidence/emulator-replan.txt`).

## Deploy
1. Provision AWS infrastructure: `cd terraform && terraform init && terraform apply`
2. Install AWS Load Balancer Controller into `kube-system`.
3. Build & push the 11 Online Boutique images to ECR (`linux/amd64`, tagged with commit SHA).
4. Deploy `onlineboutique` Helm release in `online-boutique` with `helm/values-eks.yaml` and apply `k8s/ingress.yaml`.
5. Install `kube-prometheus-stack` (`kps`) in `monitoring` with `monitoring/kps-values.yaml`.

## Pipeline
- `.github/workflows/terraform.yml`: OIDC-authenticated Terraform plan on PRs (posted as `### Terraform plan` comment) and apply on `main` using the `production` environment.
- `.github/workflows/deploy.yml`: Matrix builds all 11 images for `linux/amd64`, pushes to ECR, upgrades the `onlineboutique` Helm release, applies `k8s/ingress.yaml`, and verifies `/_healthz` returns `200`.

## Teardown
Run these steps in exact order to avoid orphaned ALBs blocking VPC deletion:
1. `kubectl delete -f k8s/ingress.yaml` and wait until the ALB is deleted in the EC2 console.
2. `helm uninstall kps -n monitoring && helm uninstall onlineboutique -n online-boutique && helm uninstall aws-load-balancer-controller -n kube-system`
3. `cd terraform && terraform destroy`
4. Delete the `bedrock-dev-view` access key, then empty and delete `bedrock-tfstate-altsoebar0260296`.
