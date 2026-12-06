# Azure VM Monitoring with Terraform

## Overview

This project demonstrates the deployment of a monitored Azure infrastructure environment using Terraform and a GitHub Actions CI/CD pipeline.

The infrastructure is provisioned as code and includes a Linux Virtual Machine integrated with Azure Monitor for telemetry collection and monitoring. Monitoring data is collected through the Azure Monitor Agent and Data Collection Rules before being sent to a Log Analytics Workspace for analysis.

## Technologies Used

- Microsoft Azure
- Terraform
- GitHub Actions
- Azure Monitor
- Log Analytics Workspace
- Azure Monitor Agent
- Data Collection Rules
- Linux Virtual Machine

## What the Project Does

This solution:

- Deploys Azure infrastructure using Terraform
- Uses GitHub Actions to automate deployments
- Stores infrastructure configuration as code
- Deploys a Linux Virtual Machine
- Configures Azure Monitor Agent on the VM
- Collects virtual machine telemetry using Data Collection Rules
- Sends monitoring data to a Log Analytics Workspace
- Provides centralized monitoring and observability for the deployed workload

## Key Skills Demonstrated

- Infrastructure as Code (IaC)
- Azure Administration
- Azure Monitoring
- Terraform
- CI/CD Automation
- GitHub Actions
- Linux Virtual Machines
- Cloud Infrastructure Deployment

## Author

Ali