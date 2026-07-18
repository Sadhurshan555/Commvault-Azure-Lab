# 🚀 Commvault Enterprise Backup Lab on Microsoft Azure

## Overview

This project demonstrates how to build a small enterprise backup environment using **Microsoft Azure**, **Terraform**, and **Commvault**. The lab simulates a real-world infrastructure where Windows and Linux servers are protected using a centralized Commvault backup solution.

The entire infrastructure is deployed as Infrastructure as Code (IaC) using Terraform, allowing the environment to be recreated quickly and consistently. This project is designed for learning, portfolio development, and interview preparation for roles such as Backup Administrator, Infrastructure Engineer, Systems Engineer, and Cloud Engineer.

---

# Project Objectives

- Deploy Azure infrastructure using Terraform
- Build a multi-server enterprise backup environment
- Install and configure Commvault
- Protect both Windows and Linux workloads
- Perform full and incremental backups
- Configure storage libraries and storage policies
- Schedule automated backup jobs
- Monitor backup operations
- Perform file-level restores
- Simulate disaster recovery scenarios
- Document every step of the deployment

---

# Architecture

```
                           Internet
                               │
                      Remote Desktop / SSH
                               │
                      Azure Public IP Addresses
                               │
                  --------------------------------
                               │
                     Azure Resource Group
                               │
                     Virtual Network (10.10.0.0/16)
                               │
                      Server Subnet (10.10.1.0/24)
                               │
        -----------------------------------------------------
        │             │               │                    │
        │             │               │                    │
   CommServe      MediaAgent    Windows Client      Ubuntu Client
        │             │               │                    │
        │             │               │                    │
        └─────────────┴───────────────┴────────────────────┘
                              │
                    Storage Policy
                              │
                     Disk Library (128GB)
                              │
                    Azure Managed Disk
```

---

# Infrastructure

## Azure Resource Group

```
rg-commvault-lab
```

---

## Virtual Network

| Item | Value |
|------|-------|
| Address Space | 10.10.0.0/16 |
| Subnet | 10.10.1.0/24 |

---

## Virtual Machines

| Server | Operating System | IP Address | Size | Purpose |
|---------|-----------------|------------|------|---------|
| CommServe | Windows Server 2022 | 10.10.1.10 | Standard_B2s | Central management server |
| MediaAgent | Windows Server 2022 | 10.10.1.20 | Standard_B2s | Backup storage and data movement |
| Windows Client | Windows Server 2022 | 10.10.1.30 | Standard_B1ms | Protected Windows workload |
| Ubuntu Client | Ubuntu 24.04 LTS | 10.10.1.40 | Standard_B1ms | Protected Linux workload |

---

# Azure Resources

- Resource Group
- Virtual Network
- Subnet
- Network Security Group
- Public IP Addresses
- Network Interfaces
- Azure Storage Account
- Managed Disk
- Windows Virtual Machines
- Linux Virtual Machine

---

# Terraform Resources Used

- azurerm_resource_group
- azurerm_virtual_network
- azurerm_subnet
- azurerm_network_security_group
- azurerm_network_security_rule
- azurerm_public_ip
- azurerm_network_interface
- azurerm_windows_virtual_machine
- azurerm_linux_virtual_machine
- azurerm_storage_account
- azurerm_managed_disk
- azurerm_virtual_machine_data_disk_attachment

---

# Commvault Components

## CommServe

Acts as the central management server.

Responsibilities:

- Manage clients
- Create storage policies
- Configure schedules
- Configure backup plans
- Manage MediaAgents
- Maintain CommServe Database
- Job monitoring
- Reporting
- Restore operations

---

## MediaAgent

Responsible for moving backup data between clients and storage.

Responsibilities

- Data movement
- Compression
- Deduplication
- Storage management
- Library management
- Data verification

---

## Windows Client

A protected Windows server.

The following will be backed up:

- C Drive
- D Drive
- User Profiles
- Documents
- IIS (optional)
- SQL Server (optional)

---

## Ubuntu Client

A protected Linux server.

Folders protected:

```
/home

/etc

/var

/opt
```

---

# Disk Library

A 128GB Azure Managed Disk is attached to the MediaAgent.

This disk will be configured as:

```
Disk Library
```

inside Commvault.

---

# Storage Policy

Create a Storage Policy named:

```
AzureStoragePolicy
```

Configuration

- Primary Copy
- MediaAgent
- Disk Library
- Compression Enabled
- Deduplication Enabled (optional)

---

# Backup Workflow

```
Client

↓

CommServe

↓

MediaAgent

↓

Disk Library

↓

Azure Managed Disk
```

---

# Backup Jobs

The lab will perform

- Full Backup
- Incremental Backup
- Synthetic Full
- Manual Backup
- Scheduled Backup

---

# Restore Scenarios

The following restore scenarios will be tested.

## Windows

- Restore deleted files
- Restore folders
- Restore previous versions

## Linux

- Restore deleted configuration files
- Restore user home directories
- Restore application files

---

# Security

Network Security Group Rules

| Port | Purpose |
|------|----------|
| 3389 | Remote Desktop |
| 22 | SSH |
| 443 | HTTPS |
| 5985 | WinRM |
| 5986 | Secure WinRM |

---

# Future Improvements

Possible future enhancements

- Azure Backup comparison
- Blob Storage as Cloud Library
- SQL Server backup
- Microsoft Exchange backup
- Active Directory backup
- VMware integration
- Hyper-V backup
- Azure Files backup
- NAS backup
- Tape Library simulation
- Disaster Recovery
- CommServe LiveSync
- Monitoring with Azure Monitor
- Log Analytics integration

---

# Skills Demonstrated

## Azure

- Azure Virtual Machines
- Azure Networking
- Resource Groups
- Managed Disks
- Storage Accounts
- Public IP
- NSG
- Infrastructure Deployment

---

## Terraform

- Infrastructure as Code
- Variables
- Outputs
- Resources
- Dependencies
- Azure Provider

---

## Windows Server

- Server Deployment
- Remote Desktop
- Storage Management
- Networking
- Windows Administration

---

## Linux

- Ubuntu Server
- SSH
- File System
- Package Management
- Linux Administration

---

## Backup Administration

- Commvault Installation
- CommServe Configuration
- MediaAgent Configuration
- Client Installation
- Storage Policy
- Backup Scheduling
- Restore Operations
- Job Monitoring
- Backup Troubleshooting

---

# Learning Outcomes

By completing this project you will gain practical experience with:

- Azure Infrastructure
- Terraform
- Enterprise Backup Solutions
- Windows Administration
- Linux Administration
- Storage Management
- Disaster Recovery
- Backup Planning
- Infrastructure Documentation
- Enterprise IT Operations

---

# Repository Structure

```
Commvault-Azure-Lab
│
├── terraform
│   ├── main.tf
│   ├── variables.tf
│   ├── terraform.tfvars
│
├── screenshots
│
│   ├── 01-resource-group.png
│   ├── 02-network.png
│   ├── 03-vms.png
│   ├── 04-commserve.png
│   ├── 05-mediaagent.png
│   ├── 06-windows-client.png
│   ├── 07-ubuntu-client.png
│   ├── 08-storage-policy.png
│   ├── 09-backup-job.png
│   └── 10-restore-job.png
│
├── docs
│
│   ├── Installation.md
│   ├── Backup.md
│   ├── Restore.md
│   ├── Troubleshooting.md
│
└── README.md
```

---

# Deployment

```bash
terraform init
```

```bash
terraform validate
```

```bash
terraform plan
```

```bash
terraform apply
```

---

# Installation Order

1. Deploy Azure infrastructure using Terraform
2. Configure Windows networking
3. Configure Ubuntu networking
4. Install CommServe
5. Install MediaAgent
6. Attach Disk Library
7. Create Storage Policy
8. Install Windows Client
9. Install Ubuntu Client
10. Perform Full Backup
11. Perform Incremental Backup
12. Test File-Level Restore
13. Simulate Disaster Recovery
14. Document Results

---

# Project Goal

The goal of this project is to build a realistic enterprise backup environment that demonstrates practical knowledge of Microsoft Azure, Terraform, Windows Server, Linux, and Commvault. It serves as a hands-on portfolio project to showcase infrastructure automation, backup administration, disaster recovery planning, and enterprise IT operations using industry-standard tools and best practices.