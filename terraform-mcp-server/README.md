# Kubernetes Manifests for Terraform MCP Server

This repository contains Kubernetes manifests for deploying the HashiCorp Terraform MCP Server in a Kubernetes cluster.

## Overview

The HashiCorp Terraform MCP Server is deployed as a Kubernetes deployment and exposed via an AWS Application Load Balancer (ALB). This allows the server to be accessible from Cursor or VSCode.

## Repository Structure

- `namespace.yaml`: Creates the `mcp` namespace
- `deployment.yaml`: Deploys the `hashicorp/terraform-mcp-server` container
- `service.yaml`: Exposes the deployment on port 8080 within the cluster
- `ingress.yaml`: Configures an AWS Application Load Balancer (ALB) for external access
- `all-in-one.yaml`: Combined manifest containing all resources
- `deploy.sh`: Script to deploy resources individually
- `deploy-all-in-one.sh`: Script to deploy all resources at once

## Deployment

See the detailed deployment instructions in the [README.md](README.md) file.

## Configuration

The Terraform MCP Server is configured with the following environment variables:
- `TRANSPORT_MODE=streamable-http`: Sets the transport mode to streamable HTTP
- `TRANSPORT_HOST=0.0.0.0`: Binds the server to all network interfaces

## License

This repository is licensed under the [MIT License](LICENSE).
