# Azure Hub-and-Spoke Landing Zone (Terraform)

![Terraform](https://img.shields.io/badge/Terraform-1.6+-7B42BC?style=for-the-badge&logo=terraform&logoColor=white)
![Azure](https://img.shields.io/badge/Microsoft_Azure-0089D6?style=for-the-badge&logo=microsoft-azure&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)

Production-ready, modular **Azure Hub-and-Spoke Landing Zone** built with Terraform. Implements centralized security, network segmentation across **Web**, **Application**, and **Data** tiers, and shared governance services.

---

## Architecture Flow

```mermaid
graph TD
    Users["Users / Clients"] --> Internet["Internet"]
    Internet --> AFD["Azure Front Door / CDN (Global LB + DDoS)"]
    AFD --> AzFW["Azure Firewall (Centralized Egress/Ingress)"]
    AzFW --> Hub["Hub VNet (Shared Services)"]

    subgraph HubServices["Hub VNet Shared Services"]
        Bastion["Azure Bastion (Secure RDP/SSH)"]
        AppGW["Application Gateway (WAF + L7 LB)"]
        DNS["Private DNS Zones"]
        DDoS["DDoS Protection Plan"]
        LA["Monitoring & Log Analytics"]
        KV["Key Vault (Secrets/Keys)"]
        HubNSG["Network Security Groups"]
    end

    Hub --> WebSpoke["Spoke VNet - Web Tier"]
    Hub --> AppSpoke["Spoke VNet - Application Tier"]
    Hub --> DataSpoke["Spoke VNet - Data Tier"]

    WebSpoke --> WebSub["Frontend + Backend + Database (SQL/DB) + NSG/UDR"]
    AppSpoke --> AppSub["App + Worker + Cache (Redis) + Storage + NSG/UDR"]
    DataSpoke --> DataSub["Analytics (ADF/Synapse) + Reporting (Power BI) + ADLS Gen2 + NSG/UDR"]
```

---

## Repository Structure

```text
azure-hub-spoke-landing-zone/
├── .gitignore
├── LICENSE
├── README.md
├── environments/
│   ├── dev/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── terraform.tfvars.example
│   ├── uat/
│   └── prod/
└── modules/
    ├── hub/
    │   └── main.tf
    └── spoke/
        └── main.tf
```

---

## Quick Start

```bash
cd environments/dev
cp terraform.tfvars.example terraform.tfvars
# Edit terraform.tfvars with your subscription and naming values

terraform init
terraform validate
terraform plan -out=tfplan
terraform apply tfplan
```
