# AWS Two-Tier Infrastructure Provisioning with Terraform

Provision a modular AWS two-tier infrastructure on Amazon Web Services using Terraform, Infrastructure as Code (IaC), reusable Terraform modules, secure network segmentation, automated EC2 bootstrapping with NGINX, an Amazon RDS MySQL database, and remote Terraform state management.

---

## 📖 Overview

This project provisions a complete AWS two-tier infrastructure using Terraform.

The infrastructure is organized into reusable Terraform modules that separate networking, security, compute, database, and backend resources into independent components, improving maintainability, scalability, and reusability.

To support collaborative Infrastructure as Code workflows, Terraform state is managed remotely using an Amazon S3 backend with native Terraform state locking.

The backend infrastructure is provisioned through a dedicated **bootstrap-backend** configuration before the main infrastructure is initialized, following a common production pattern for Terraform projects.

The application tier is deployed on an Ubuntu EC2 instance where NGINX is automatically installed and configured using EC2 `user_data`. The database tier is provisioned as an Amazon RDS MySQL instance within private subnets, with access restricted through Security Groups following the principle of least privilege.

---

## ✨ Features

- Modular Terraform architecture
- Reusable Infrastructure as Code (IaC) modules
- Automated EC2 provisioning
- Automated NGINX installation using `user_data`
- Secure two-tier architecture
- Amazon RDS MySQL deployed in private subnets
- Multi-AZ network design
- Remote Terraform state stored in Amazon S3
- Native Terraform state locking (`use_lockfile`)
- Repeatable infrastructure deployments
- Clean separation of infrastructure components

---

## 🏗️ Architecture

```text
                           Internet
                               │
                       Internet Gateway
                               │
                      Public Route Table
                               │
                    Public Subnet (AZ1)
                               │
                     EC2 Instance (NGINX)
                               │
                Security Group (MySQL 3306)
                               │
                     Private Route Table
                               │
              Private Subnets (Multi-AZ)
                               │
                     Amazon RDS MySQL
```

---

## ☁️ Infrastructure Components

This project provisions the following AWS resources:

- Amazon VPC
- Public Subnets
- Private Subnets
- Internet Gateway
- NAT Gateway
- Public Route Table
- Private Route Table
- Security Groups
- Ubuntu EC2 Instance
- Amazon RDS MySQL
- Amazon S3 Backend for Terraform State

---

## 📦 Terraform Modules

| Module | Responsibility |
|---------|----------------|
| **bootstrap-backend** | Provisions the Amazon S3 remote backend |
| **vpc** | Creates the Virtual Private Cloud |
| **networking** | Creates public/private subnets, Internet Gateway, NAT Gateway and route tables |
| **security-group** | Configures EC2 and RDS Security Groups |
| **compute** | Deploys the EC2 instance and bootstraps NGINX |
| **database** | Provisions the Amazon RDS MySQL database |

---

## 📂 Project Structure

```text
terraform-aws-two-tier-app/
│
├── bootstrap-backend/
├── modules/
│   ├── compute/
│   ├── database/
│   ├── networking/
│   ├── security-group/
│   └── vpc/
│
├── backend.tf
├── main.tf
├── outputs.tf
├── providers.tf
├── variables.tf
├── terraform.tfvars.example
├── README.md
└── images/
```

---

## 🔐 Remote State Management

Terraform state is managed remotely using an Amazon S3 backend.

The backend infrastructure is provisioned using the **bootstrap-backend** Terraform configuration before the application infrastructure is initialized, following a common production pattern used in Infrastructure as Code projects.

Backend features include:

- Amazon S3 Backend
- Bucket Versioning
- Server-side Encryption
- Native Terraform State Locking (`use_lockfile = true`)

---

## ⚙️ Prerequisites

Before deploying this project, ensure you have:

- Terraform v1.6+
- AWS CLI
- AWS Account
- Configured AWS Credentials
- Existing EC2 Key Pair

---

## 🚀 Deployment

### Bootstrap the Remote Backend

```bash
cd bootstrap-backend

terraform init

terraform apply

cd ..
```

### Deploy the Infrastructure

```bash
terraform init

terraform fmt -recursive

terraform validate

terraform plan

terraform apply
```

### Destroy the Infrastructure

```bash
terraform destroy
```

---

## 🌐 Access the Application

After deployment, Terraform outputs the EC2 public IP.

Open your browser and navigate to:

```text
http://<EC2_PUBLIC_IP>
```

---

## 📸 Screenshots

### Deployed Landing Page

The custom NGINX landing page confirms that the application tier was successfully provisioned and is accessible over HTTP.

![Landing Page](images/landing-page.png)

---

### Terraform Plan

Terraform generated an execution plan showing the resources that would be provisioned before any changes were made.

![Terraform Plan](images/terraform-plan.png)

---

### Terraform Apply

Terraform successfully provisioned the AWS infrastructure.

![Terraform Apply](images/terraform-apply.png)

---

### Terraform Outputs

Terraform outputs expose deployment information including the application URL, EC2 public IP, and Amazon RDS endpoint.

![Terraform Outputs](images/terraform-output.png)

---

### Infrastructure Validation (No Drift)

A subsequent `terraform plan` confirms that the deployed infrastructure matches the Terraform configuration.

![Terraform No Drift](images/terraform-no-drift.png)

---

### VPC Resource Map

Overview of the deployed networking architecture including the VPC, subnets, gateways, and route tables.

![VPC Resource Map](images/vpc-resource-map.png)

---

### Amazon EC2 Instance

Ubuntu EC2 instance running the NGINX application tier.

![EC2 Instance](images/ec2-instance.png)

---

### Internet Gateway

Provides internet connectivity for resources within the public subnet.

![Internet Gateway](images/internet-gateway.png)

---

### NAT Gateway

Provides outbound internet access for resources hosted within private subnets.

![NAT Gateway](images/nat-gateway.png)

---

### Route Tables

Public and private route tables controlling traffic throughout the VPC.

![Route Tables](images/route-tables.png)

---

### Public & Private Subnets

Public and private subnet configuration spanning multiple Availability Zones.

![Subnets](images/subnets.png)

---

### RDS DB Subnet Group

Amazon RDS subnet group built from the private subnets.

![RDS DB Subnet Group](images/rds-subnets.png)

---

### RDS Security Group

Least-privilege Security Group allowing database access only from the EC2 application tier.

![RDS Security Group](images/security-group-rds.png)

---

### Amazon RDS MySQL Instance

Amazon RDS MySQL deployed within private subnets as the database tier.

![Amazon RDS](images/rds-instance.png)

---

## 🛠️ Technologies Used

- Terraform
- Amazon Web Services (AWS)
- Amazon VPC
- Amazon EC2
- Amazon RDS (MySQL)
- Amazon S3
- Ubuntu Server
- NGINX
- Git
- GitHub

---

## 💡 Key Concepts Demonstrated

- Infrastructure as Code (IaC)
- Modular Terraform Architecture
- Terraform Modules
- Remote State Management
- Amazon S3 Backend
- Native Terraform State Locking
- Infrastructure Automation
- AWS Networking
- EC2 Provisioning
- Resource Dependencies
- Automated EC2 Bootstrapping
- Secure Two-Tier Architecture

---

## 📚 Key Takeaways

- Designed reusable Terraform modules for infrastructure provisioning.
- Automated AWS infrastructure deployment using Infrastructure as Code.
- Implemented automated server configuration using EC2 `user_data`.
- Configured a remote Terraform backend using Amazon S3.
- Applied secure network segmentation between the application and database tiers.
- Improved infrastructure maintainability through modular architecture.

---

## 👨‍💻 Author

**Anthony Ajibola-Ajo**

- GitHub: https://github.com/ajotony
- LinkedIn: https://linkedin.com/in/anthony-ajibola-ajo

---

## Acknowledgements

This project was developed as part of the **30-Day Terraform Challenge** organized by **HashiCorp User Group Lagos** and **HashiCorp User Group Ibadan**, applying Infrastructure as Code principles and Terraform best practices to build a secure, modular AWS two-tier infrastructure.