# AWS Multi-Environment Infrastructure with Terraform

## Project Overview

This project demonstrates the implementation of a professional Multi-Environment Infrastructure (Dev & Prod) using Terraform. It follows real-world DevOps practices such as Infrastructure as Code (IaC), remote state management, and environment isolation.

The goal of this project is to design a scalable, secure, and maintainable infrastructure setup that can be used in real production environments.

---

## Architecture

The project uses a directory-based environment isolation strategy:

- Development (Dev)
  - Used for testing and learning
  - Uses low-cost resources like t2.micro

- Production (Prod)
  - Simulates real production environment
  - Uses higher configuration like t3.medium
  - Separate infrastructure to avoid impact from dev

Each environment is completely isolated using separate folders and separate Terraform state files.

---

## Key Features

- Remote State Management  
  Terraform state files are stored in Amazon S3 instead of local machine for better collaboration and safety.

- State Locking  
  Amazon DynamoDB is used to prevent multiple users from modifying infrastructure at the same time.

- Environment Isolation  
  Dev and Prod are separated using directory structure to avoid accidental changes.

- Infrastructure as Code (IaC)  
  All AWS resources are created and managed using Terraform code.

- Security Best Practices  
  .gitignore is used to avoid pushing sensitive files like state files and secrets to GitHub.

---

## AWS Resources Used

- VPC (Dev & Prod)
- Subnet
- EC2 Instance
- Security Groups
- Amazon S3 (Remote Backend)
- Amazon DynamoDB (State Locking)

---

## Project Structure

terraform-project-4/
├── dev/
│   ├── main.tf
│   ├── variables.tf
│   ├── dev.tfvars
│   └── backend.tf
│
├── prod/
│   ├── main.tf
│   ├── variables.tf
│   ├── prod.tfvars
│   └── backend.tf
│
└── .gitignore

---

## How to Deploy

Step 1: Initialize Terraform

cd dev  
terraform init  

---

Step 2: Plan Infrastructure

terraform plan -var-file="dev.tfvars"  

---

Step 3: Apply Infrastructure

terraform apply -var-file="dev.tfvars"  

---

Step 4: Destroy Infrastructure (if needed)

terraform destroy -var-file="dev.tfvars"  

---

## Learning Outcome

After completing this project, I learned:

- How to implement Terraform remote backend using S3  
- How to use DynamoDB for state locking  
- How to manage multiple environments (Dev & Prod)  
- How to structure Terraform projects in real-world scenarios  
- How to follow DevOps best practices  

---

## Author

Sushma  
Aspiring Cloud & DevOps Engineer
