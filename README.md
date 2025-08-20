# Mono Terraform Infrastructure API AWS

Terraform configuration for AWS infrastructure setup.

## Prerequisites

- Terraform >= 0.14
- AWS CLI configured
- IAM role: `mock-cd-role` with appropriate permissions

## Usage

```bash
# Validate
terraform init

# Initialize
terraform validate

# Plan with environment
terraform plan -var-file="profile-dev.tfvars"

# Apply
terraform apply -var-file="profile-dev.tfvars"
```

## Environments

- `profile-dev.tfvars` - Development
- `profile-uat.tfvars` - UAT  
- `profile-prod.tfvars` - Production

## Resources

- VPC and subnet data sources
- IAM roles for EC2, Lambda, Gateway
- AWS provider v3.55.0