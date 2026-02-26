#!/bin/bash

echo "💥 === Starting Destruction Process === 💥"

echo "--> Step 1: Deleting Load Generator Pod (if exists)..."
kubectl delete pod load-generator --ignore-not-found=true

echo "--> Step 2: Deleting Kubernetes Manifests & Ingress (ALB)..."
kubectl delete -f 03_RetailStore_k8s_manifests_with_Data_Plane_ScheduleAnyway/ -R --ignore-not-found=true

echo "⏳ Waiting 15 seconds for AWS ALB (Load Balancer) to start deleting..."
sleep 15

echo "--> Step 3: Destroying AWS Data Plane (RDS, DynamoDB, Redis, SQS)..."
cd 02_AWS_Data_Plane_terraform-manifests
terraform destroy -auto-approve
cd ..

echo "--> Step 4: Destroying Metrics Server..."
cd 01_Metrics_Server_terraform-manifests
terraform destroy -auto-approve
cd ..

echo "🧹 === Environment Destroyed Successfully! A to Z Cleaned! === 🧹"