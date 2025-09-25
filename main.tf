# main.tf - Infrastructure as Code Demonstration
# This file defines infrastructure using Terraform syntax

terraform {
  required_version = ">= 1.0.0"
  required_providers {
    # Docker provider would manage Docker containers
    docker = {
      source  = "kreuzwerker/docker"
      version = "3.0.2"
    }
    # Local provider manages local files
    local = {
      source  = "hashicorp/local"
      version = "2.4.0"
    }
  }
}

# Provider configuration
provider "docker" {
  # In real scenario, this connects to Docker daemon
  host = "unix:///var/run/docker.sock"
}

provider "local" {
  # Local provider requires no configuration
}

# Docker Image Resource
resource "docker_image" "app_image" {
  name = "nginx:alpine"
  
  # Keep the image locally after creation
  keep_locally = true
}

# Docker Container Resource
resource "docker_container" "app_container" {
  name  = "my-web-app"
  image = docker_image.app_image.image_id
  
  # Port mapping: container port 80 to host port 8080
  ports {
    internal = 80
    external = 8080
  }
  
  # Environment variables
  env = [
    "NGINX_HOST=localhost",
    "NGINX_PORT=80"
  ]
  
  # Restart policy
  restart = "unless-stopped"
}

# Local file resource to demonstrate file creation
resource "local_file" "config_file" {
  filename = "application-config.json"
  content = jsonencode({
    application_name = "Terraform-Demo-App"
    version         = "1.0.0"
    container_name  = docker_container.app_container.name
    port_mapping    = "80:8080"
    status          = "deployed"
    timestamp       = timestamp()
  })
}

# Local file for deployment script
resource "local_file" "deployment_script" {
  filename = "deploy-app.sh"
  content = <<-EOT
    #!/bin/bash
    echo "🚀 Application Deployment Script"
    echo "📦 Container: ${docker_container.app_container.name}"
    echo "🌐 Access URL: http://localhost:8080"
    echo "✅ Status: Deployed via Terraform IaC"
    echo "🕐 Deployed at: $(date)"
  EOT
}

# Output values to show after deployment
output "application_url" {
  value       = "http://localhost:8080"
  description = "URL to access the deployed application"
}

output "container_status" {
  value       = docker_container.app_container.status
  description = "Status of the Docker container"
}

output "config_file_path" {
  value       = local_file.config_file.filename
  description = "Path to the generated configuration file"
}

output "deployment_script" {
  value       = local_file.deployment_script.filename
  description = "Path to the deployment script"
}

output "terraform_commands" {
  value = <<-EOT
    Terraform Workflow:
    1. terraform init    - Initialize Terraform
    2. terraform plan    - Show execution plan
    3. terraform apply   - Create infrastructure
    4. terraform destroy - Clean up resources
  EOT
}
