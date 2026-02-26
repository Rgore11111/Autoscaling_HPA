#!/bin/bash

# Exit immediately if a command exits with a non-zero status
set -e

echo "🚀 === Starting Creation Process === 🚀"

echo "--> Step 1: Provisioning Metrics Server..."
cd 01_Metrics_Server_terraform-manifests
terraform init
terraform apply -auto-approve
cd ..

echo "--> Step 2: Provisioning AWS Data Plane (RDS, DynamoDB, Redis, SQS)..."
cd 02_AWS_Data_Plane_terraform-manifests
terraform init
terraform apply -auto-approve
cd ..

echo "⏳ Waiting 30 seconds for AWS resources to settle..."
sleep 30

echo "--> Step 3: Deploying Kubernetes Manifests..."
kubectl apply -f 03_RetailStore_k8s_manifests_with_Data_Plane_ScheduleAnyway/ -R

echo "✅ === Environment Created Successfully! === ✅"
echo "Run 'kubectl get pods' to check the pods status."