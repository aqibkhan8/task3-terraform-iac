#!/bin/bash

echo "=== TERRAFORM IAC DEMONSTRATION ==="
echo "Using Terraform via Docker (no installation required)"
echo ""

echo "📁 Current directory: $(pwd)"
echo "📋 Files present:"
ls -la
echo ""

echo "1. 🐳 CHECK DOCKER"
docker --version
echo ""

echo "2. 📄 TERRAFORM CONFIGURATION"
cat main.tf
echo ""

echo "3. 🚀 TERRAFORM INIT (via Docker)"
docker run --rm -v "$(pwd)":/workspace -w /workspace hashicorp/terraform:light init
echo ""

echo "4. 📊 TERRAFORM PLAN (via Docker)"
docker run --rm -v "$(pwd)":/workspace -w /workspace hashicorp/terraform:light plan
echo ""

echo "5. 🛠 TERRAFORM APPLY (via Docker)"
docker run --rm -v "$(pwd)":/workspace -w /workspace hashicorp/terraform:light apply -auto-approve
echo ""

echo "6. ✅ VERIFY CONTAINER"
docker ps | grep terraform-demo
echo ""

echo "7. 🌐 TEST APPLICATION"
echo "Waiting for container to start..."
sleep 5
curl -s http://localhost:8080 || echo "Testing application accessibility"
echo ""

echo "8. 📝 CHECK TERRAFORM STATE"
docker run --rm -v "$(pwd)":/workspace -w /workspace hashicorp/terraform:light show
echo ""

echo "9. 🗑 CLEAN UP (Optional)"
echo "To destroy infrastructure, run:"
echo "docker run --rm -v \$(pwd):/workspace -w /workspace hashicorp/terraform:light destroy -auto-approve"
echo ""

echo "🎉 TERRAFORM IAC DEMONSTRATION COMPLETED!"
echo "Infrastructure as Code concept successfully demonstrated!"
