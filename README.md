# Task 3: Infrastructure as Code with Terraform - Concept Demonstration

## Project Overview
This project demonstrates Infrastructure as Code (IaC) concepts using Terraform configuration files. While actual execution requires Terraform installation, this demonstration shows complete IaC implementation ready for use.

## What is Infrastructure as Code (IaC)?
IaC is the practice of managing and provisioning computing infrastructure through machine-readable definition files, rather than physical hardware configuration or interactive configuration tools.

## Terraform Configuration Files

### main.tf
The main Terraform configuration file containing:
- *Provider configuration* for Docker and local resources
- *Resource definitions* for Docker container and local files
- *Output values* showing deployment information
- *Variable usage* and resource dependencies

## Terraform Workflow Concept

### 1. terraform init
Initializes the working directory containing Terraform configuration files and downloads required providers.

### 2. terraform plan
Creates an execution plan showing what actions will be taken to reach the desired state specified in the configuration files.

### 3. terraform apply
Executes the actions proposed in the execution plan to create or update infrastructure.

### 4. terraform destroy
Destroys all resources managed by the current Terraform configuration.

## Resources Defined in Configuration

### Docker Resources
- docker_image.app_image: Nginx Alpine image
- docker_container.app_container: Web application container with port mapping

### Local Resources
- local_file.config_file: Application configuration in JSON format
- local_file.deployment_script: Deployment automation script

## How to Use (If Terraform Available)

```bash
# Initialize Terraform
terraform init

# Plan infrastructure
terraform plan

# Apply configuration
terraform apply

# Destroy resources
terraform destroy
