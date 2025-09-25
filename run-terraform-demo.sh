#!/bin/bash

echo "=== TERRAFORM IAC DEMONSTRATION (Docker-Free) ==="
echo "Demonstrating Infrastructure as Code concepts without Docker"
echo ""

echo "📁 Current directory: $(pwd)"
echo "📋 Initial files:"
ls -la
echo ""

echo "1. 🚀 DOWNLOAD TERRAFORM BINARY"
# Download Terraform binary (no installation needed)
curl -L -o terraform.zip https://releases.hashicorp.com/terraform/1.5.7/terraform_1.5.7_linux_amd64.zip
unzip -o terraform.zip
./terraform --version
echo ""

echo "2. 📄 TERRAFORM CONFIGURATION PREVIEW"
echo "Main Terraform file (main.tf):"
cat main.tf | head -20
echo "..."
echo ""

echo "3. 🔧 TERRAFORM INIT"
./terraform init
echo ""

echo "4. 📊 TERRAFORM PLAN"
./terraform plan
echo ""

echo "5. 🛠 TERRAFORM APPLY"
./terraform apply -auto-approve
echo ""

echo "6. ✅ VERIFY CREATED FILES"
echo "Files created by Terraform:"
ls -la
echo ""

echo "7. 📖 CHECK CONFIGURATION FILE"
cat app-config.json
echo ""

echo "8. 🎯 SIMULATE APPLICATION STARTUP"
chmod +x start-app.sh
./start-app.sh
echo ""

echo "9. 📝 CHECK DEPLOYMENT LOG"
cat deployment.log
echo ""

echo "10. 🗑 CLEAN UP"
./terraform destroy -auto-approve
echo "Cleaned up all resources"
echo ""

echo "🎉 TERRAFORM IAC DEMONSTRATION COMPLETED SUCCESSFULLY!"
echo "Infrastructure as Code concept demonstrated without Docker!"
