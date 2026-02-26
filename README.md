# Terraform Azure Multi-VM Infrastructure

## Overview
This project provisions:

- Azure Resource Group
- Virtual Network
- Subnet
- Network Security Group
- 2 Linux Virtual Machines
- Azure Bastion access

## Tech Stack
- Terraform
- Microsoft Azure

## How to Deploy

```bash
terraform init
terraform plan
terraform apply

Architecture

VNet
└── Subnet
├── NSG (Allow 22, 80)
├── VM-0
└── VM-1