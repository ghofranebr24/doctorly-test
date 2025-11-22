# Terraform Multi-Environment Setup

This project spins up an Ubuntu EC2 instance with Ansible installed, ready to deploy your applications across dev and prod environments.

## What It Does

Creates an Ubuntu EC2 instance that:
- Automatically finds the latest Ubuntu AMI (no hardcoded IDs!)
- Installs Ansible on first boot
- Runs your playbooks automatically
- Sets up Docker

## Start

```bash
# 1. Initialize
terraform init -backend-config=envs/dev/backend.hcl

# 2. See what will be created
terraform plan -var-file=envs/dev/vars.tfvars

# 3. Create the infrastructure
terraform apply -var-file=envs/dev/vars.tfvars

# 5. SSH into your server
ssh -i ~/.ssh/your-key.pem ubuntu@$(terraform output -raw instance_public_ip)
```

## File Structure

```
envs/dev/     - Dev environment settings
envs/prod/    - Production environment settings
providers/    - AWS/GCP configurations
scripts/      - Ansible installation script
```

## Switching Environments

```bash
# Development
terraform apply -var-file=envs/dev/vars.tfvars

# Production  
terraform apply -var-file=envs/prod/vars.tfvars
```

## Cleaning Up

```bash
terraform destroy -var-file=envs/dev/vars.tfvars
```
