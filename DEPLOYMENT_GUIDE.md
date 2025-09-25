
# InnovateMart Project Bedrock – Infrastructure Deployment

## Project Overview
For this assignment, I deployed the InnovateMart retail store application on AWS using **Terraform** and **EKS**.  
I started by testing things manually in the console and with AWS CLI to understand how they fit together, and then moved to Infrastructure as Code.  
The goal was to practice both the fundamentals and automation.

---

## Architecture Implementation

### Core Infrastructure
- **VPC**: Custom VPC with public and private subnets in `us-east-1`.
- **EKS Cluster**: Kubernetes (v1.32) cluster with managed node groups.
- **Nodes**: Two `t3.medium` worker nodes.
- **Networking**: Configured route tables and security groups for communication.

### Application Deployment
- Deployed the **retail-store-sample-app** (UI, catalog, carts, orders, checkout).
- Exposed the application using a **LoadBalancer** type service.
- Verified pods and health checks were passing.

---

## Implementation Approach

### Manual First
- Set up AWS CLI and confirmed permissions.
- Created an EKS cluster manually and connected with `kubectl`.
- Deployed sample services to confirm connectivity.
- Learned about resource dependencies and order of setup.

### Terraform Automation
- Wrote custom Terraform configs step by step.
- Fixed real issues like:
  - Provider version mismatches.
  - EKS API server connectivity problems.
  - Timing/dependency issues between resources.

---

## Access Information

### Application Access
- Accessible via the AWS Load Balancer created by Kubernetes.
- For local testing:
  ```bash
  kubectl port-forward svc/ui 8080:80
  # then open http://localhost:8080
  ````

### Developer Access

* **IAM User**: `innovatemart-dev-ro`
* **Permissions**: Read-only (EKS cluster info, describe resources, view logs).

---

## Technical Specifications

* **Kubernetes**: v1.32.8
* **Terraform**: v1.13.3
* **AWS Provider**: v5.100.0
* **Node Type**: `t3.medium`
* **Databases**:

  * PostgreSQL (orders) – RDS
  * MySQL (catalog) – RDS
  * DynamoDB (carts) – pay-per-request
* **Secrets**: Stored in AWS Secrets Manager

---

## Bonus Objectives

* RDS PostgreSQL for orders service
* RDS MySQL for catalog service
* DynamoDB for carts
* No plaintext passwords – used Secrets Manager

I also tried to set up advanced networking with a custom domain and HTTPS. After 3 failed attempts and seeing the costs adding up, I decided to stop. 

---

## Challenges & Learning

### Terraform Problems

* The AWS provider kept throwing plugin errors → had to delete and reinstall `.terraform` multiple times.
* Accidentally created duplicate resources in my code that broke things.
* State file issues when I tried to upgrade the EKS version.

### Kubernetes Issues

* RBAC permissions weren’t working at first — the API server wasn’t ready when Terraform tried to configure it.
* Had to learn how to manually fix things with `kubectl` when Terraform failed.

### Database Migration

* Switching to RDS was tricky:

  * Credentials management.
  * Security groups configuration.
  * Making sure the app could actually connect.

---

## Repository Structure

```
infrastructure/    # Terraform configs
application/       # Kubernetes manifests
.github/workflows/ # CI/CD pipeline
```
