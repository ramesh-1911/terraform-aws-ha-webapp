Terraform AWS Highly Available Web Application Infrastructure
📌 Overview

This project provisions a production-grade 3-tier AWS architecture using Terraform Infrastructure as Code.


Architecture includes:

VPC with public and private subnets (Multi-AZ)

Application Load Balancer

Auto Scaling Group (EC2)

Bastion Host for secure SSH access

Private RDS MySQL database

Remote Terraform backend with state locking


🏗 Architecture Diagram
Internet
    |
Application Load Balancer (Public)
    |
Auto Scaling Group (Private Subnets)
    |
RDS MySQL (Private Subnets)
    |
Secure Access via Bastion Host


⚙️ Tech Stack

Terraform

AWS EC2, VPC, ALB, ASG

RDS MySQL

IAM

S3 + DynamoDB (Remote Backend)

Amazon Linux


🚀 Features

Highly Available Multi-AZ architecture

Auto-scaling backend servers

Zero-trust network security

Secure SSH access via Bastion Host

Modular Terraform codebase

Production-ready infrastructure design


🛠 How To Deploy
terraform init
terraform plan
terraform apply


🧹 Cleanup (IMPORTANT)
terraform destroy
