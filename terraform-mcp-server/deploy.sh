#!/bin/bash

# Deploy Terraform MCP Server to Kubernetes
# This script applies the Kubernetes manifests in the correct order

set -e

echo "Deploying Terraform MCP Server to Kubernetes..."

# Create namespace first
echo "Creating namespace..."
kubectl apply -f namespace.yaml

# Apply deployment, service, and ingress
echo "Deploying resources..."
kubectl apply -f deployment.yaml -f service.yaml -f ingress.yaml

# Verify deployment
echo "Verifying deployment..."
kubectl get pods -n mcp
kubectl get service -n mcp
kubectl get ingress -n mcp

echo ""
echo "Deployment complete! The Terraform MCP Server should now be accessible via the ALB."
echo "To get the ALB endpoint, run: kubectl get ingress -n mcp"
echo ""
echo "To check the status of the pods, run: kubectl get pods -n mcp"
echo "To view logs, run: kubectl logs -n mcp deployment/terraform-mcp-server"
