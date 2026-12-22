# Project 5 – Canary Release Platform with Nginx Weighted Routing

## 1. Project Overview & Architecture
This project implements a canary deployment workflow on AWS using **Terraform**, **Ansible**, **Bash**, and an **Nginx** load balancer. Traffic is distributed across **two stable backends (v1)** and **one canary backend (v2)** using weighted upstream routing (e.g., stable weight `9`, canary weight `1`).

### Flow
1. **Deploy:** Ansible deploys `v2` only to the canary backend while stable remains on `v1`.
2. **Route:** Nginx load balancer routes a small fraction of traffic to the canary backend.
3. **Test:** Bash smoke tests and a 50-request traffic sampler validate HTTP status and version responses.
4. **Decide:** Healthy `v2` is promoted to stable; failing `v2` triggers an automated rollback to stable-only routing.

### Directory Structure
- `terraform/`: Modular AWS infrastructure (`network`, `load_balancer`, `backends`)
- `ansible/`: Roles (`backend`, `load_balancer`) and playbooks (`deploy-canary.yml`, `promote.yml`)
- `scripts/`: Bash scripts (`smoke-test.sh`, `sample-traffic.sh`, `rollback.sh`)
- `screenshots/`: Verification evidence for Parts 1–5
- `docs/`: Deployment logs and architecture diagram
- `report/`: Final PDF report

## 2. Prerequisites
- AWS CLI configured with valid credentials and default region
- Terraform >= 1.5
- Ansible >= 2.14
- Existing AWS EC2 Key Pair (`.pem` stored outside the repository)
- Git and Bash/curl

## 3. Exact Deployment Sequence
```bash
# 1. Provision infrastructure
cd terraform
cp terraform.tfvars.example terraform.tfvars   # edit key_name & admin_cidr
terraform init
terraform fmt -recursive
terraform validate
terraform plan
terraform apply -auto-approve
terraform output
cd ..

# 2. Deploy canary (v1 stable weight 9, v2 canary weight 1)
ansible-playbook -i ansible/inventory.ini ansible/playbooks/deploy-canary.yml

# 3. Sample weighted traffic (50 requests)
./scripts/sample-traffic.sh "http://<LB_PUBLIC_IP>" 50

# 4. Promote healthy v2 to stable
ansible-playbook -i ansible/inventory.ini ansible/playbooks/promote.yml
