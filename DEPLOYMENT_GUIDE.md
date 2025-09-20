# InnovateMart Project Bedrock - Deployment Guide

## Project Overview

This project implements a production-ready AWS EKS infrastructure for InnovateMart's retail store application. The infrastructure was built using Terraform for infrastructure as code and Kubernetes for application deployment, following the requirements for Project Bedrock.

## Architecture Summary

The infrastructure consists of a VPC with public and private subnets in the us-east-1 region. The EKS cluster runs Kubernetes version 1.32 with managed node groups using t3.medium instances. The retail store application includes multiple microservices: UI service, catalog service, cart service, orders service, and checkout service.

For database persistence, I implemented AWS managed services including RDS PostgreSQL for the orders service, RDS MySQL for the catalog service, and DynamoDB for the carts service, replacing the original in-cluster databases.

## Access Instructions

The application is accessible through the AWS Load Balancer. The DNS endpoint for the load balancer will be provided separately in the credentials document.

For development and testing purposes, you can also access the application using port-forwarding:

```bash
kubectl port-forward svc/ui 8080:80
```

Then access the application at http://localhost:8080

## Developer Access

I have created a dedicated IAM user for developer access with read-only permissions. The complete credentials including both console access and API credentials have been prepared and will be submitted separately through the designated credential submission field, as instructed. No credentials are stored in this repository.

The developer account has been configured with appropriate read-only permissions for:
- Viewing EKS cluster information and status
- Checking pod status and deployment information
- Viewing service details and logs
- Monitoring database instances without modification capabilities

## Core Requirements Implementation

All core requirements have been successfully implemented and tested:

- EKS cluster and VPC provisioned completely through Terraform code
- IAM roles and policies configured with least privilege access principles
- CI/CD pipeline using GitHub Actions with proper branch-based automation
- All microservices deployed and operational within the cluster
- Read-only developer IAM user properly configured with necessary permissions

## Bonus Objectives Implementation

### Bonus 4.1 - Managed Persistence Layer: Completed

I successfully implemented the managed persistence layer by provisioning and configuring:

- RDS PostgreSQL instance for orders service
- RDS MySQL instance for catalog service  
- DynamoDB table for carts service
- Secure credential management through AWS Secrets Manager
- Updated Kubernetes ConfigMaps and Secrets to use managed services

The database instances were configured with cost-effective settings (db.t3.micro) while maintaining production readiness.

### Bonus 4.2 - Advanced Networking: Partially Implemented

I attempted to implement the advanced networking bonus objective but encountered significant challenges that led me to make a strategic decision to pause full implementation.

During my attempts to configure the AWS Load Balancer Controller and implement HTTPS termination with custom domain routing, I faced two main issues:

First, I encountered unexpected configuration errors that required multiple attempts to resolve. Each failed attempt resulted in accumulated AWS resource costs.

Second, as I worked through these issues, I realized that some of the advanced networking features would require ongoing costs that might not be sustainable for the project timeline. The ALB costs, potential Route 53 and certificate manager expenses, were adding up quickly considering the project constraints. The security considerations around certificate management and domain configuration were particularly complex, so I prioritized maintaining a stable, working submission. 

## Technical Details

- EKS Cluster: Kubernetes version 1.32, 2 t3.medium worker nodes
- Database Instances: db.t3.micro with 20GB storage, optimized for cost
- Security: IAM least privilege principles, security group isolation, AWS Secrets Manager
- Cost Optimization: Pay-per-request DynamoDB billing, single AZ RDS deployment

## Repository Structure

- infrastructure/ - Complete Terraform configurations for all AWS resources
- application/ - Kubernetes manifests and application configuration
- .github/workflows/ - CI/CD pipeline definitions for automated deployment
- docs/ - Additional documentation and architecture diagrams


This implementation represents a complete production-ready infrastructure with appropriate security controls and cost management considerations, demonstrating the core requirements while making responsible decisions about optional enhancements.
