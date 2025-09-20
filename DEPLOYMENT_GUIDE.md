# InnovateMart Project Bedrock - Deployment & Architecture Guide

## Overview
This document describes the infrastructure and deployment process for InnovateMart's retail store application on Amazon EKS. The infrastructure is provisioned using Terraform, and the application is deployed using standard Kubernetes manifests.

## Architecture
The architecture consists of:
- A Terraform-provisioned VPC with public and private subnets.
- An Amazon EKS cluster with a managed node group running in the private subnets.
- The retail-store-sample-app deployed with in-cluster dependencies (MySQL, Redis, RabbitMQ, etc.).

## How to Access the Application
Once deployed, the UI service is exposed internally. To access it, use port-forwarding:
```bash
kubectl port-forward svc/ui-service 8080:80
