# 🚀 MODULAR AWS INFRASTRUCTURE USING TERRAFORM

## 📖 PROJECT OVERVIEW

This project demonstrates the implementation of Infrastructure as Code (IaC) principles using Terraform to automate the provisioning and management of AWS resources. The infrastructure is designed using a modular architecture, where individual components such as IAM, VPC, and EC2 are separated into reusable Terraform modules.

The primary objective of this project is to improve infrastructure maintainability, scalability, and reusability by eliminating manual cloud resource provisioning. Through this approach, the same infrastructure components can be reused across multiple environments while maintaining consistent configurations and deployment standards.

The project includes the creation of a custom AWS networking environment, identity and access management configurations, and compute resources, all provisioned through Terraform code. Separate development and production environments are maintained to demonstrate real-world cloud deployment practices and environment isolation strategies.

---

## 🎯 OBJECTIVES

* Design reusable Terraform modules for IAM, VPC, and EC2 resources.
* Provision AWS infrastructure through code instead of manual console-only setup.
* Implement Infrastructure as Code (IaC) best practices.
* Separate development and production environments using environment-specific configurations.
* Implement secure access management using IAM users, groups, and policies.
* Build a custom VPC with public and private subnet architecture.
* Configure route tables, Internet Gateway, and DNS support.
* Launch and secure EC2 instances using Security Groups.
* Improve infrastructure scalability, maintainability, and automation.

---

## 🛠️ TECHNOLOGIES USED

### Cloud Platform

* Amazon Web Services (AWS)

### Infrastructure as Code

* Terraform

### AWS Services

* IAM (Identity and Access Management)
* VPC (Virtual Private Cloud)
* EC2 (Elastic Compute Cloud)
* Security Groups
* Route Tables
* Internet Gateway

### Development Tools

* Visual Studio Code
* Git
* GitHub

---

## 🏗️ PROJECT ARCHITECTURE

The project follows a modular architecture where the root configuration invokes reusable Terraform modules responsible for provisioning AWS resources.

```text
Terraform Root Module
        │
 ┌──────┼──────┐
 │      │      │
IAM    VPC    EC2
 │      │      │
Users  Subnets Instance
Groups Routes  Security Groups
Policies IGW
```

This architecture promotes separation of concerns, code reusability, and easier infrastructure maintenance.

---

## 📂 PROJECT STRUCTURE

```text
modular-infra-8/
│
├── development/
│   ├── main.tf
│   ├── outputs.tf
│   └── variables.tf
│
├── production/
│   ├── main.tf
│   ├── outputs.tf
│   └── variables.tf
│
└── modules/
    ├── ec2/
    ├── iam/
    └── vpc/
```

---

## ✨ KEY FEATURES

* Reusable Terraform Modules
* Modular Infrastructure Design
* Infrastructure as Code (IaC)
* Environment Separation (Development & Production)
* Automated AWS Resource Provisioning
* Cloud Networking Implementation
* IAM-Based Access Management
* Security Group Configuration
* Scalable and Maintainable Architecture

---

## ☁️ AWS RESOURCES CREATED

### IAM Module

* IAM Users
* IAM Groups
* IAM Policies
* User Login Profiles

### VPC Module

* Custom VPC
* Public Subnets
* Private Subnets
* Route Tables
* Route Associations
* Internet Gateway

### EC2 Module

* Ubuntu EC2 Instance
* Security Groups
* Network Configuration
* Public IP Assignment

---

## 📊 RESULTS

The project successfully automated the deployment of AWS infrastructure using Terraform. All resources were provisioned through code, eliminating the need for manual configuration through the AWS Management Console.

The modular design improved code organization and reusability while demonstrating industry-standard Infrastructure as Code practices. The deployment successfully created IAM resources, networking infrastructure, and compute resources within AWS, validating the effectiveness of the modular architecture approach.

---

## 📚 SKILLS DEMONSTRATED

* Terraform
* Infrastructure as Code (IaC)
* AWS Cloud Services
* IAM Management
* VPC Networking
* EC2 Provisioning
* Cloud Security
* DevOps Fundamentals
* Infrastructure Automation
* Modular Architecture Design

---

## 🚀 FUTURE ENHANCEMENTS

* Application Load Balancer (ALB)
* Auto Scaling Groups
* Amazon RDS Integration
* CloudWatch Monitoring
* Remote State Management (S3 + DynamoDB)
* CI/CD Integration using GitHub Actions

---

## 👩‍💻 AUTHOR

Samrudhi Ghanate

Cloud Computing Student | AWS Enthusiast | Terraform Learner
