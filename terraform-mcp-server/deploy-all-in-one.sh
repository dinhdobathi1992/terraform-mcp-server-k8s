#!/bin/bash

# Deploy Terraform MCP Server to Kubernetes using the all-in-one manifest
# This script applies all resources at once

set -e

echo "Deploying Terraform MCP Server to Kubernetes using all-in-one manifest..."

# Apply all resources at once
echo "Deploying all resources..."
kubectl apply -f all-in-one.yaml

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
