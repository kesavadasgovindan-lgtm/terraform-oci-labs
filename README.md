# Terraform OCI Infrastructure

Provisioning Oracle Cloud Infrastructure (OCI) using Terraform with reusable modules and a remote state backend.

---

## Overview

This project demonstrates Infrastructure as Code (IaC) by provisioning networking and compute resources in Oracle Cloud Infrastructure (OCI) using Terraform.

The infrastructure is organized into reusable modules and uses an OCI Object Storage bucket as the Terraform remote backend for state management.

---

## Technologies

- Terraform
- Oracle Cloud Infrastructure (OCI)
- Git
- GitHub
- Linux
- SSH

---

## Infrastructure Created

The project provisions the following OCI resources:

- Virtual Cloud Network (VCN)
- Public Subnet
- Internet Gateway
- Route Table
- Security List
- Ubuntu Compute Instance
- Remote Terraform State (OCI Object Storage)

---

## Project Structure

```text
.
├── backend.tf
├── locals.tf
├── main.tf
├── provider.tf
├── variables.tf
├── versions.tf
│
└── modules
    ├── network
    │   ├── main.tf
    │   ├── outputs.tf
    │   └── variables.tf
    │
    └── compute
        ├── main.tf
        ├── outputs.tf
        └── variables.tf
```

---

## Architecture

```text
                   Terraform

                        │

        ┌───────────────┴───────────────┐

        │                               │

 Network Module                  Compute Module

        │                               │

        │                               │

       VCN ------------------------> Compute Instance

        │

   Public Subnet

        │

 ┌──────┴─────────┐

 │                │

Internet Gateway  Route Table

        │

 Security List
```

---

## Terraform Commands

Initialize Terraform

```bash
terraform init
```

Validate configuration

```bash
terraform validate
```

Preview execution plan

```bash
terraform plan
```

Apply infrastructure

```bash
terraform apply
```

Destroy infrastructure

```bash
terraform destroy
```

---

## Concepts Demonstrated

- Terraform Providers
- Resources
- Variables
- Locals
- Outputs
- Data Sources
- Modules
- State Management
- Remote Backend
- Git Version Control

---

## Security

Sensitive files are excluded using `.gitignore`.

Examples include:

- terraform.tfstate
- terraform.tfstate.backup
- terraform.tfvars
- .terraform/

---

## Skills Demonstrated

- Infrastructure as Code (IaC)
- Oracle Cloud Infrastructure
- Terraform Modules
- Remote State Management
- Networking
- Compute Provisioning
- Git & GitHub

---

## Author

**Kesavadas Govindan**

GitHub: https://github.com/kesavadasgovindan-lgtm
