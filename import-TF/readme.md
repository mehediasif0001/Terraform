# Terraform Import Guide for Microsoft Azure (`azurerm`)

A practical reference guide for bringing existing, manually created **Azure** infrastructure (Portal / CLI / ARM deployments) under **Terraform** management without destroying or recreating resources.

---

## 📋 Overview

Importing maps an existing Azure Resource Manager (ARM) resource to a `resource` block in your `.tf` configuration and records it in your Terraform state file (`terraform.tfstate`).

### Available Methods

| Method | Terraform Version | Generates `.tf` Code | Best For |
| :--- | :--- | :--- | :--- |
| **`import` Block** (Recommended) | `1.5+` | Yes (`-generate-config-out`) | CI/CD pipelines, PR reviews, and bulk Azure imports |
| **`terraform query`** | `1.14+` | Yes | Discovering unmanaged Azure resources when IDs aren't handy |
| **`terraform import` CLI** | All versions | No (manual) | Legacy setups or quick single-resource fixes |

---

### Quick Setup Before Importing (providers.tf)

1. Create a providers.tf file (or add this to the top of main.tf)

   

## 🚀 Step-by-Step Workflow (`import` Block)

### 1. Find the Azure Resource ID
Grab the full ARM Resource ID from the **Azure Portal** (*Resource -> Overview -> JSON View* or *Properties*) or via **Azure CLI**:
```bash
az group show --name "my-existing-rg" --query id --output tsv
# Output: /subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/my-existing-rg
```

### 2. Define the `import` Block
Create an `imports.tf` file pointing to your target Terraform address (`to`) and the Azure Resource ID (`id`):

```hcl
import {
  to = azurerm_resource_group.prod_rg
  id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/my-existing-rg"
}
```

### 3. Auto-Generate the `resource` Configuration
Run `terraform plan` with `-generate-config-out` so Terraform generates the matching `azurerm` block automatically:

```bash
terraform plan -generate-config-out=generated.tf
```

### 4. Review & Clean Up Generated Code
Open `generated.tf`, strip out unnecessary read-only/default arguments, and move the clean `resource` block into your main `.tf` file (e.g., `main.tf`):

```hcl
resource "azurerm_resource_group" "prod_rg" {
  name     = "my-existing-rg"
  location = "Southeast Asia"
}
```

> **Why is the `resource` block required?**  
> The `import` block is a one-time bridge that loads the Azure resource into `terraform.tfstate`. The `resource` block is your permanent IaC definition. Without it, Terraform assumes you deleted the resource from code and will plan to **destroy** it on the next run.

### 5. Apply the Import
Run `terraform apply` and verify the plan shows `1 to import, 0 to add, 0 to change, 0 to destroy`:

```bash
terraform apply
```

### 6. Remove the `import` Block (Cleanup)
Once imported, delete the `import` block from `imports.tf` (keep the `resource` block in `main.tf`) and verify zero drift:

```bash
terraform plan
# Expected output: No changes. Your infrastructure matches the configuration.
```

---


## 🔄 Bulk Import Example (`for_each` with Azure)

Instead of writing separate `import` blocks for every resource, you can use `for_each` to import multiple existing Azure Resource Groups at once:

```hcl
locals {
  my_rgs = {
    dev  = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-dev"
    prod = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-prod"
  }
}

import {
  for_each = local.my_rgs
  to       = azurerm_resource_group.app_rg[each.key]
  id       = each.value
}

resource "azurerm_resource_group" "app_rg" {
  for_each = local.my_rgs
  name     = "rg-${each.key}"
  location = "Southeast Asia"
}
```
> **Why avoid `-generate-config-out` for bulk imports?**  
> Terraform's auto-generator does not create dynamic `for_each` blocks.
>  Instead, it outputs separate, repetitive `resource` blocks for every item (e.g., `app_rg["dev"]`, `app_rg["prod"]`),
>  which defeats the purpose of keeping bulk code DRY and clean.

---

## 💻 Legacy CLI Command (`terraform import`)

If you are using an older Terraform version or importing a single Azure resource manually:

1. Write the matching `azurerm` `resource` block in your `.tf` file first.
2. Run the CLI command with the full ARM Resource ID:
   ```bash
   terraform import azurerm_storage_account.logs \
     "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/prod-rg/providers/Microsoft.Storage/storageAccounts/prodlogssa01"
   ```
   *(Note: Wrap indexed addresses in single quotes in bash/zsh, e.g., `'azurerm_resource_group.env["prod"]'`)*
3. Run `terraform plan` and adjust your `.tf` attributes until there is zero configuration drift.

---

## ⚠️ Azure-Specific Tips & Gotchas
* **Case sensitivity in Azure IDs:** Azure Resource IDs must match the exact provider casing expected by the `azurerm` provider (e.g., `resourceGroups`, `Microsoft.Network`, `virtualNetworks`). Always check the **Import** section at the bottom of the resource's [Terraform `azurerm` Registry Docs](https://terraform.io).
* **Child resources & Sub-resources:** In Azure, resources like Subnets (`azurerm_subnet`), NSG Rules (`azurerm_network_security_rule`), or Key Vault Secrets (`azurerm_key_vault_secret`) have their own separate ARM IDs and must be imported individually alongside their parent resource.
* **Back up remote state:** If storing state in an **Azure Storage Account** (`azurerm` backend), ensure **Blob Versioning** or **Soft Delete** is enabled before running imports.
* **Watch out for drift:** Importing updates state only—it does not modify Azure. However, omitting existing `tags` or settings in your `.tf` block will cause the next `terraform apply` to overwrite or remove them in Azure.



## ⚠️ Best Practices: Manual vs. Auto-Gen & File Separation

### 1. Manual `resource` Block vs. Auto-Generate (`-generate-config-out`)

| Aspect | Manual `resource` Block | Auto-Gen (`-generate-config-out`) |
| :--- | :--- | :--- |
| **Workflow** | Write a clean `resource` block in `main.tf` beforehand, then run `terraform apply`. | Write only `imports.tf` and run `terraform plan -generate-config-out=generated.tf`. |
| **Code Output** | **Clean & structured:** Contains only required arguments (e.g., `name`, `location`) and `for_each` loops. | **Verbose & raw:** Dumps all cloud defaults, `null`, and read-only attributes. Does not generate `for_each`. |
| **When to Use** | Small resources (e.g., Resource Groups) or bulk `for_each` imports. | Large, complex resources (e.g., AKS Clusters, VMs) with many settings. |

### 2. How to Separate `main.tf` After Auto-Gen
1. **Generate:** Start with `imports.tf` and run `terraform plan -generate-config-out=generated.tf`.
2. **Clean & Move:** Strip unnecessary `null`/default lines from `generated.tf`, move the clean `resource` block into `main.tf`, and delete `generated.tf`.
3. **Apply & Cleanup:** Run `terraform apply`, then delete `imports.tf`.
4. **Final State:** Only `main.tf` and `terraform.tfstate` remain (`terraform plan` -> `No changes.`).

### 3. Quick Azure Reminders
- **Exact Casing:** Azure IDs are case-sensitive (`resourceGroups`, `Microsoft.Network`, etc.).
- **State Backup:** Enable Blob Versioning on your Azure Storage backend before importing.
- **Avoid Drift:** Match existing tags/settings in `main.tf` so the next `apply` doesn't overwrite them.
