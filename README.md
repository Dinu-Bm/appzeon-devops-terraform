# Appzeon – Terraform + AWS DevOps Task

## Overview
This project provisions a production-ready AWS infrastructure using Terraform as part of the DevOps Engineer interview task.

## Architecture
- VPC with CIDR 10.0.0.0/16
- 2 Public Subnets and 2 Private Subnets across 2 AZs
- Internet Gateway and NAT Gateway
- Application Load Balancer in public subnets
- EC2 instance in private subnet
- IAM role with least privilege access (CloudWatch Logs only)
- Remote Terraform state using S3 and DynamoDB locking

## Terraform Best Practices
- Modular Terraform design
- Remote backend for state management
- Clean variables and outputs
- Secure networking and least privilege IAM

## How to Run
terraform init  
terraform validate  
terraform plan  

## Notes
S3 bucket and DynamoDB table for remote backend are created manually before Terraform initialization.
