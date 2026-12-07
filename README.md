# Azure Secure Connectivity Using Terraform

![Azure](https://img.shields.io/badge/Azure-0078D4?logo=microsoftazure&logoColor=white)
![Terraform](https://img.shields.io/badge/Terraform-844FBA?logo=terraform&logoColor=white)
![Azure DevOps](https://img.shields.io/badge/Azure%20DevOps-0078D7?logo=azuredevops&logoColor=white)

## Project Overview

This project demonstrates a production-inspired Azure Hub-and-Spoke network architecture using Terraform and Azure DevOps CI/CD pipelines.

The infrastructure implements centralized outbound traffic control through Azure Firewall and secure connectivity to Azure Storage Accounts using Private Endpoints and Service Endpoints.

The project focuses on Azure networking, private DNS resolution, traffic routing, network security and automated infrastructure provisioning.

---

## Architecture

The infrastructure consists of two virtual networks connected through bidirectional VNet peering.

### Hub VNet

- Azure Firewall (Basic SKU)
- Azure Firewall Policy
- Application Rule Collections
- Firewall and Management Subnets
- Public IP Addresses

### Spoke VNet

- Linux Virtual Machine without a public IP
- Network Security Group
- User Defined Route Table
- Service Endpoint-enabled Workload Subnet
- Dedicated Private Endpoint Subnet
- Two Azure Storage Accounts
- Private DNS Zone and VNet Link

### High-Level Design

![Azure Secure Connectivity HLD](screenshots/secure-connectivity-hld.png)

---

## Key Implementation Highlights

- Implemented a **Hub-and-Spoke network architecture** using reusable Terraform modules.
- Configured **Azure Firewall** for centralized outbound traffic filtering.
- Configured **Application Rules** to block YouTube while allowing other HTTP/HTTPS traffic.
- Implemented **Service Endpoint** connectivity with subnet-based Storage Account network restrictions.
- Implemented **Private Endpoint** connectivity with public network access disabled.
- Configured **Private DNS Zone** for private hostname resolution.
- Managed Terraform remote state using **Azure Blob Storage**.
- Integrated **Azure Key Vault** for VM credentials.
- Configured **Azure DevOps CI/CD pipelines** with automated validation and manual approval.

---

## Network Design

**Region:** Central India

| Network | Address Space | Subnet | Subnet CIDR |
|---|---|---|---|
| Hub VNet | `10.0.0.0/16` | AzureFirewallSubnet | `10.0.1.0/26` |
| Hub VNet | `10.0.0.0/16` | AzureFirewallManagementSubnet | `10.0.2.0/26` |
| Spoke VNet | `10.1.0.0/16` | snet-vm-dev | `10.1.1.0/24` |
| Spoke VNet | `10.1.0.0/16` | snet-pe-dev | `10.1.2.0/24` |

---

## Traffic Flow

### Internet Traffic

`Workload VM → UDR → Azure Firewall → Internet`

Internet-bound traffic follows the default route `0.0.0.0/0` through Azure Firewall, where application rules control outbound HTTP and HTTPS traffic.

### Service Endpoint Traffic

`Workload VM → Service Endpoint Route → Azure Storage`

The Storage Account hostname resolves to a public IP address. Azure service-specific routes take precedence over the default UDR, allowing Storage traffic to bypass Azure Firewall.

Storage network access is restricted to the authorized workload subnet.

### Private Endpoint Traffic

`Workload VM → Private Endpoint → Azure Blob Storage`

The Storage Account hostname resolves to the Private Endpoint IP through the Private DNS Zone linked to the Spoke VNet.

Public network access is disabled on the Storage Account. Azure Firewall DNS proxy is not used in this implementation.

---

## Terraform Project Structure

The project follows a modular Terraform approach, separating reusable resource modules from environment-specific configurations.

```text
azure-secure-connectivity-terraform/
│
├── environments/
│   └── dev/
│       ├── main.tf
│       ├── provider.tf
│       ├── terraform.tfvars
│       └── variable.tf
│
├── modules/
│   ├── resource_group/
│   ├── virtual_network/
│   ├── subnet/
│   ├── vnet_peering/
│   ├── azure_firewall/
│   ├── azure_firewall_policy/
│   ├── azure_firewall_rule_collection/
│   ├── route_table/
│   ├── nsg/
│   ├── compute/
│   ├── storage_account/
│   ├── storage_account_network_rule/
│   ├── private_endpoint/
│   ├── private_dns_zone/
│   └── ...
│
├── pipelines/
│   ├── pr-pipeline.yaml
│   └── main-pipeline.yaml
│
├── .gitignore
└── README.md
```

Terraform modules use `for_each`, dynamic blocks, complex variables, optional attributes and cross-module output references.

Remote state is managed using Azure Blob Storage with native state locking.

---

## CI/CD Pipeline

Separate Azure DevOps YAML pipelines are configured for Pull Request validation and infrastructure deployment.

### Pull Request Pipeline

The PR pipeline validates infrastructure changes before merging into the main branch.

![PR Pipeline Success](screenshots/pr_pipeline.png)

### Main Deployment Pipeline

The main pipeline is configured to generate and publish a Terraform execution plan, followed by manual approval and deployment using the saved plan artifact.
![Main Pipeline Success](screenshots/main_pipeline.png)

```mermaid
flowchart TD
    A[Feature Branch] --> B[Pull Request]
    B --> C[PR Validation Pipeline]
    C --> D[Review and Approval]
    D --> E[Merge to Main]
    E --> F[Terraform Plan]
    F --> G[Publish Plan Artifact]
    G --> H[Manual Approval]
    H --> I[Download Plan Artifact]
    I --> J[Terraform Apply]
```
---

## Validation and Testing

Network connectivity, DNS resolution, routing and security configurations
were validated from the workload VM.

| Test Scenario | Observed Result |
|---|---|
| Google connectivity | HTTP 200 - Accessible |
| YouTube connectivity | Connection blocked as expected |
| Service Endpoint DNS resolution | Public IP address |
| Private Endpoint DNS resolution | Private IP address |
| Internet routing | Via Azure Firewall |
| Service Endpoint routing | Via VirtualNetworkServiceEndpoint |
| Private Endpoint routing | Via InterfaceEndpoint |
| Private Storage public network access | Disabled |
| Service Endpoint network access | Restricted to authorized subnet |

### Effective Route Validation

Verified the effective routes of the workload VM:

- Default route (0.0.0.0/0) through Azure Firewall (10.0.1.4).
- Service Endpoint routes through the Microsoft backbone.
- Private Endpoint route (10.1.2.4/32) through InterfaceEndpoint.

![VM Effective Routes](screenshots/vm-effective-routes.png)

### Private Endpoint Connectivity

Validated HTTPS connectivity to Azure Blob Storage through the
Private Endpoint IP (10.1.2.4).

The HTTP 409 response confirms service reachability through the
private IP. Authenticated Blob Storage data operations were
outside the scope of this validation.

![Private Endpoint Connectivity](screenshots/private-endpoint-connectivity.png)

---

## Tools and Technologies

| Category | Tools / Services |
|---|---|
| Cloud Platform | Microsoft Azure |
| Infrastructure as Code | Terraform |
| CI/CD | Azure DevOps |
| Version Control | Git, GitHub |
| Networking | VNet, VNet Peering, UDR |
| Network Security | Azure Firewall, NSG |
| Secure Connectivity | Private Endpoint, Service Endpoint |
| DNS | Azure Private DNS Zone |
| Secrets Management | Azure Key Vault |
| Remote State | Azure Storage Account |
| Code Quality & Security | TFLint, tfsec |
| Cost Estimation | Infracost |

---

## Deployment

### Prerequisites

- Azure subscription and required permissions
- Terraform and Azure CLI
- Existing Azure Storage backend
- Existing Azure Key Vault and VM credential secret

Update the subscription, backend configuration, resource names and Key Vault references before deployment.

```bash
git clone https://github.com/Vikas-Shrivastava-hub/azure-secure-connectivity-terraform.git

cd azure-secure-connectivity-terraform/environments/dev

az login

terraform init

terraform validate

terraform plan -out=tfplan

terraform apply tfplan
```

Review the execution plan before applying it.

### Cleanup

Destroy the lab infrastructure after testing to avoid unnecessary Azure charges.

```bash
terraform destroy
```

Do not commit Terraform state files, execution plans or credentials to version control.

---

## What I Learned From This Project

- Designing secure Hub-and-Spoke network architectures.
- Understanding Azure route selection and longest prefix matching.
- Implementing Private Endpoints and Service Endpoints.
- Configuring and troubleshooting private DNS resolution.
- Managing Azure Firewall policies and network access restrictions.
- Building reusable Terraform modules.
- Implementing CI/CD pipelines with security scanning and cost estimation.
- Managing Terraform plan artifacts and approval-based deployments.
- Troubleshooting Azure networking, Terraform and pipeline issues.

---

## Author

**Vikas Shrivastava**

DevOps Engineer | Azure | Terraform | Azure DevOps
