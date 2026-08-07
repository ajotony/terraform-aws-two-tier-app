# AWS Two-Tier Infrastructure with Terraform

A production-inspired AWS two-tier infrastructure provisioned using Terraform with a modular Infrastructure as Code (IaC) approach. The project deploys a secure networking environment, an EC2 instance running NGINX, and an Amazon RDS MySQL database hosted within private subnets. Terraform state is stored remotely in Amazon S3 for reliable and collaborative infrastructure management.

---

## Architecture

The infrastructure consists of:

- Custom Amazon VPC
- Public and Private Subnets across multiple Availability Zones
- Internet Gateway
- NAT Gateway
- Public and Private Route Tables
- EC2 Instance running NGINX
- Amazon RDS MySQL deployed in private subnets
- Security Groups implementing least-privilege communication
- Remote Terraform State stored in Amazon S3

---

## Project Structure

```text
terraform-aws-two-tier-app/
├── bootstrap-backend/
├── modules/
│   ├── compute/
│   ├── database/
│   ├── networking/
│   ├── security-group/
│   └── vpc/
├── backend.tf
├── main.tf
├── outputs.tf
├── providers.tf
├── variables.tf
├── terraform.tfvars.example
├── .gitignore
├── README.md
└── images/
```

---

## Features

- Modular Terraform architecture
- Remote Terraform state using Amazon S3
- Custom VPC networking
- Public and private subnet segmentation
- Multi-AZ deployment
- Internet Gateway and NAT Gateway
- EC2 application tier running NGINX
- Amazon RDS MySQL database tier
- Least-privilege Security Groups
- Infrastructure outputs for deployment verification

---

## Technologies

- Terraform
- AWS VPC
- Amazon EC2
- Amazon RDS (MySQL)
- Amazon S3
- NGINX

---

## Deployment

Initialize Terraform

```bash
terraform init
```

Review the execution plan

```bash
terraform plan
```

Provision the infrastructure

```bash
terraform apply
```

View deployment outputs

```bash
terraform output
```

Verify no infrastructure drift

```bash
terraform plan
```

Destroy the infrastructure

```bash
terraform destroy
```

---

# Project Walkthrough

## Deployed Landing Page

![Landing Page](images/landing-page.png)

---

## Terraform Plan

![Terraform Plan](images/terraform-plan.png)

---

## Terraform Apply

![Terraform Apply](images/terraform-apply.png)

---

## Terraform Outputs

![Terraform Outputs](images/terraform-output.png)

---

## Infrastructure Validation (No Drift)

![Terraform No Drift](images/terraform-no-drift.png)

---

## VPC Resource Map

![VPC Resource Map](images/vpc-resource-map.png)

---

## Amazon EC2 Instance

![EC2 Instance](images/ec2-instance.png)

---

## Internet Gateway

![Internet Gateway](images/internet-gateway.png)

---

## NAT Gateway

![NAT Gateway](images/nat-gateway.png)

---

## Route Tables

![Route Tables](images/route-tables.png)

---

## Public & Private Subnets

![Subnets](images/subnets.png)

---

## RDS DB Subnet Group

![RDS DB Subnet Group](images/rds-subnets.png)

---

## RDS Security Group

![RDS Security Group](images/security-group-rds.png)

---

## Amazon RDS MySQL Instance

![Amazon RDS](images/rds-instance.png)

---

## Future Improvements

- Application Load Balancer
- Auto Scaling Group
- Bastion Host
- HTTPS with AWS Certificate Manager (ACM)
- AWS Secrets Manager
- CloudWatch Monitoring
- GitHub Actions CI/CD
- Multi-environment deployments
- Terraform Cloud backend

---

## Author

**Anthony Ajibola-Ajo**

Cloud & DevOps Engineer

- LinkedIn: https://www.linkedin.com/in/anthonyajibolaajo/
- GitHub: https://github.com/ajotony