# Terraform AWS Highly Available 3-Tier Architecture 🚀

Production-grade AWS 3-tier infrastructure built using Terraform Infrastructure as Code (IaC).  
This project demonstrates real-world cloud architecture design, automation, security best practices, and high availability principles.

---

## 📌 Architecture Overview

This architecture follows a secure and scalable 3-tier design:

- Public access handled via Application Load Balancer  
- Application layer deployed in private subnets using Auto Scaling Group  
- Database tier isolated in private subnets  
- Secure SSH access through Bastion Host  
- Terraform remote backend with state locking  

---

## 🖼 Architecture Diagram

![AWS 3 Tier Architecture](architecture/terraform-aws-3tier-architecture.png)

---

## 🏗 Infrastructure Components

### Networking Layer
- Custom VPC with CIDR block
- Public Subnets (ALB + Bastion Host)
- Private Subnets (Application + Database)
- Internet Gateway
- NAT Gateway for outbound internet access
- Route Tables with controlled routing

---

### Compute Layer
- EC2 Auto Scaling Group
- Launch Template configuration
- Auto Healing and Scaling
- Application servers deployed in private subnets

---

### Load Balancing Layer
- Application Load Balancer (ALB)
- Target Groups
- Health Checks
- Internet-facing traffic routing

---

### Database Layer
- Amazon RDS MySQL
- Private Subnet placement
- Security Group isolation
- Production-style subnet groups

---

### Security Layer
- Bastion Host for secure SSH access
- Least privilege Security Groups
- No public access to application or database layer
- Controlled inbound and outbound rules

---

### Terraform Backend
- Remote state stored in S3
- State locking using DynamoDB
- Prevents concurrent state corruption

---

## ⚙️ Tech Stack

- Terraform
- AWS EC2
- VPC
- Application Load Balancer (ALB)
- Auto Scaling Group (ASG)
- RDS MySQL
- IAM
- S3 & DynamoDB (Terraform Backend)
- Amazon Linux

---

## 📂 Project Structure

terraform-aws-ha-3tier-architecture
│
├── envs
│ └── dev
│ ├── main.tf
│ ├── provider.tf
│ ├── backend.tf
│ ├── variables.tf
│ ├── outputs.tf
│
├── modules
│ ├── vpc
│ ├── alb
│ ├── asg
│ ├── bastion
│ ├── rds
│ └── security_groups
│
├── screenshots
├── architecture
└── README.md


---

## 🚀 Deployment Steps

### Initialize Terraform

```bash
terraform init
```
Validate Execution Plan
```bash 
terraform plan
```
Apply Infrastructure
```bash 
terraform apply
```
Type:
```bash
yes
```

📤 Terraform Outputs
After deployment Terraform provides:

ALB DNS URL
Bastion Host Public IP
RDS Endpoint
These outputs are used for validation and access.

📸 Deployment Evidence

Screenshots are available inside /screenshots folder:

Terraform Apply Success 
![alt text](<screenshots/01-terraform-apply-success + terraform-outputs.png.png>)
Load Balancer Active
![alt text](screenshots/04-alb-active.png.png)
Auto Scaling Group Running
![alt text](screenshots/06-auto-scaling-group.png.png)
Target Group Health Check
![alt text](screenshots/05-target-group-healthy.png.png)
RDS Database Available
![alt text](screenshots/07-rds-database.png.png)
Live Application Access
![screenshots/08-alb-webpage.png.png]


🧹 Cleanup (Important)

Always destroy resources after testing to avoid AWS charges:
```bash
terraform destroy
```
🎯 Key Learning Outcomes

Production Infrastructure Automation using Terraform
AWS Networking & Security Architecture
State Management with Remote Backend
High Availability Design Patterns
Auto Scaling & Load Balancing
Secure Cloud Access Architecture

📎 Author
Ramesh
DevOps Engineer | AWS | Terraform | CI/CD

GitHub: https://github.com/ramesh-1911

⭐ If you found this project useful, give it a star!