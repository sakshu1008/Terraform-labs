# Azure VM Terraform Lab

This folder contains a beginner-friendly Terraform lab for provisioning a virtual machine in Azure.
It is designed to help learners understand how Terraform manages Azure resources using code.

## What You Will Learn

- how to write Terraform configuration files for Azure
- how to create an Azure resource group, virtual network, subnet, public IP, network interface, and VM
- how to use input variables to customize deployments
- how to initialize, plan, apply, and destroy infrastructure safely
- how to read outputs for deployed resources

## Files Included

- `main.tf` - core Terraform configuration for the Azure VM and supporting resources
- `variables.tf` - input variables with descriptions and default values
- `provider.tf` - Azure provider setup and authentication instructions
- `output.tf` - values returned after deployment, such as VM IP address
- `README.md` - this guide for beginners

## Prerequisites

Before using this lab, make sure you have:

1. Terraform installed: https://developer.hashicorp.com/terraform/tutorials
2. Azure CLI installed: https://learn.microsoft.com/cli/azure/install-azure-cli
3. An active Azure subscription
4. Logged in to Azure using the Azure CLI:

```bash
az login
```

5. Selected the correct subscription (if you have more than one):

```bash
az account set --subscription "<your-subscription-name-or-id>"
```

## Step-by-Step Usage

1. Open a terminal in this folder.
2. Initialize Terraform providers and modules:

```bash
terraform init
```

3. Review the planned changes before applying them:

```bash
terraform plan
```

4. Apply the configuration to create resources:

```bash
terraform apply
```

5. When prompted, type `yes` to approve the changes.

6. After deployment completes, Terraform will show the outputs such as the VM public IP.

## Beginner Tips

- `terraform init` downloads provider plugins and prepares the working directory.
- `terraform plan` shows what Terraform will create, change, or destroy without making changes.
- `terraform apply` executes the changes and provisions resources in Azure.
- Use `terraform show` to inspect the current state after deployment.

## Customizing the Lab

Open `variables.tf` and adjust values such as:

- `resource_group_name`
- `location`
- `vm_name`
- `vm_size`
- `admin_username`

If a variable has no default, Terraform may ask you to enter a value when running `terraform apply`.

## Cleaning Up

When you are done with the lab, destroy the resources to avoid charges:

```bash
terraform destroy
```

Then type `yes` when prompted.

## Troubleshooting

- If authentication fails, run `az login` again.
- If the subscription is wrong, use `az account list` and `az account set`.
- If `terraform plan` fails, check the error message for missing variables or invalid Azure settings.
