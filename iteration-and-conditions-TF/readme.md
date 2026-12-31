# Terraform Iteration & Meta-Arguments (Basic to Advanced)

This directory contains hands-on Terraform examples designed to teach students how to create and manage **multiple resources dynamically** using `count` and `for_each`.

By working through these files in order, you will learn:
- How to loop over resources using `count` and `count.index`
- How to make loops dynamic with `length()`
- Why `count` can cause unexpected resource destruction (index shifting)
- How `for_each` solves that problem using stable keys (`toset()` and `map(string)`)
- How to reference resources created with `count` vs. `for_each`

---

## 📁 Directory Contents

| File | Level | Concept | Provider |
| :--- | :--- | :--- | :--- |
| `local_provider_count_V1.tf` | Basic | Hardcoded `count = 3` with a list | `local` |
| `local_provider_count_V2.tf` | Basic+ | Dynamic `count = length(var.filename)` | `local` |
| `count_indexing_test.tf` | Intermediate | Testing `count` index behavior & destruction | `azurerm` |
| `for_each_toSet.tf` | Intermediate+ | `for_each` with `locals` and `toset()` | `azurerm` |
| `for_each_key_test.tf` | Advanced | Safe deletion using `for_each` keys | `azurerm` |
| `for_each.tf` | Advanced+ | `for_each` with `map(string)` (`each.key` & `each.value`) | `azurerm` |

---

## 🛠️ Prerequisites

- [Terraform CLI](https://developer.hashicorp.com/terraform/downloads) installed
- For `local_file` examples (`V1` and `V2`): No cloud account needed!
- For `azurerm` examples: An active Azure subscription and Azure CLI (`az login`)

---

## 📚 Learning Path (Step by Step)

### Level 1: Hardcoded `count` (`local_provider_count_V1.tf`)
When you need multiple identical resources, Terraform's `count` meta-argument creates multiple instances indexed starting from `0` (`0`, `1`, `2`, ...).

In **`local_provider_count_V1.tf`**:
- `var.files` holds a list of 3 filenames: `["dev.txt", "platform.txt", "devops.txt"]`.
- `count = 3` tells Terraform to create 3 `local_file` resources.
- `filename = var.files[count.index]` grabs each item by its index (`0`, `1`, `2`).

> **Limitation:** Because `count = 3` is hardcoded, adding a 4th item to `var.files` will **not** create a 4th file until you manually update `count`.

---

### Level 2: Dynamic `count` with `length()` (`local_provider_count_V2.tf`)
To remove the hardcoded limit from V1, use Terraform's built-in `length()` function.

In **`local_provider_count_V2.tf`**:
```hcl
resource "local_file" "file" {
  filename = var.filename[count.index]
  count    = length(var.filename)
}
```
- Now, whether `var.filename` has 3 items (`"cat.txt"`, `"dog.txt"`, `"pet.txt"`) or 100 items, Terraform automatically creates the exact number of resources needed.

---

### Level 3: The `count` Index-Shifting Problem (`count_indexing_test.tf`)
`count` identifies resources by their **numeric index** (e.g., `azurerm_resource_group.name[0]`, `[1]`, `[2]`).

In **`count_indexing_test.tf`**:
- It creates 3 Azure Resource Groups using `count = 3`.
- An Azure Storage Account depends on the first resource group:
  ```hcl
  resource_group_name = azurerm_resource_group.name[0].name
  location            = azurerm_resource_group.name[0].location
  ```
- **What happens when you shrink `count` or remove an item from the middle of a list?**
  Because Terraform tracks resources by index position (`[0]`, `[1]`, `[2]`), removing an item shifts every subsequent index down by 1. Terraform may destroy and recreate resources that didn't actually need to change.

---

### Level 4: `for_each` with `locals` & `toset()` (`for_each_toSet.tf`)
To avoid index-based tracking, use `for_each`. Note that `for_each` **cannot** accept a `list` directly—it requires either a **set** (`set(string)`) or a **map**.

In **`for_each_toSet.tf`**:
```hcl
locals {
  rg_names = toset([
    "${var.text}-resources-0",
    "${var.text}-resources-1",
    "${var.text}-resources-2",
  ])
}

resource "azurerm_resource_group" "rg_set" {
  for_each = local.rg_names
  name     = each.key
  location = "West Europe"
}
```
- `toset()` converts a list of strings into a unique, unordered set.
- `each.key` represents the current string value from the set (e.g., `"IaC-resources-0"`).
- Using `locals` keeps dynamic naming expressions clean and reusable.

---

### Level 5: Safe Deletions with `for_each` Keys (`for_each_key_test.tf`)
This lab demonstrates the biggest advantage of `for_each` over `count`.

In **`for_each_key_test.tf`**:
1. First, apply with `toset(["0", "1", "2"])` — Terraform creates 3 resource groups keyed by `"0"`, `"1"`, and `"2"`.
2. Next, remove `"1"` from the set (`toset(["0", "2"])`) and run `terraform plan`.
3. **Result:** Terraform identifies resources by **key**, not index—so it will destroy **only** resource `"1"`, leaving `"0"` and `"2"` completely untouched.

---

### Level 6: `for_each` with Maps (`for_each.tf`)
When each resource needs **different attributes** (like different names *and* different Azure regions), use a `map(string)`.

In **`for_each.tf`**:
```hcl
variable "env_locations" {
  type = map(string)
  default = {
    dev     = "East US"
    staging = "West US"
    prod    = "Central US"
  }
}

resource "azurerm_resource_group" "rgs" {
  for_each = var.env_locations

  name     = "rg-app-${each.key}" // e.g., "rg-app-dev"
  location = each.value           // e.g., "East US"
}
```
- `each.key` is the map key (`"dev"`, `"staging"`, `"prod"`).
- `each.value` is the map value (`"East US"`, `"West US"`, `"Central US"`).

This is the standard production pattern for multi-environment or multi-region deployments.

---

## ⚖️ `count` vs. `for_each` Quick Comparison

| Feature | `count` | `for_each` |
| :--- | :--- | :--- |
| **Input Type** | Number (`count = 3`) | `map` or `set` (`toset(...)`) |
| **Reference Inside Block** | `count.index` | `each.key` and `each.value` |
| **Reference From Outside** | `resource.name[0]` | `resource.name["key"]` |
| **Removing a Middle Item** | Shifts indexes (risky) | Destroys only that key (safe) |
| **Best Use Case** | Identical copies or simple toggles (`0`/`1`) | Distinct items, environments, or regions |

---

## 🚀 How to Run the Examples

To avoid file conflicts, test one `.tf` file at a time (or move it into a temporary folder):

```bash
# 1. Initialize Terraform (downloads local / azurerm providers)
terraform init

# 2. Preview what Terraform will create, change, or destroy
terraform plan

# 3. Apply the configuration
terraform apply

# 4. Clean up resources when finished
terraform destroy
```

---

## ⚠️ Common Gotchas to Watch For (Debugging Tips)

If you run `terraform plan` directly on the Azure test files, watch out for these small syntax typos—fixing them is great debugging practice!

1. **`count_indexing_test.tf`**:
   - Missing `$` in string interpolation: `"{var.tf}-rg-${count.index}"` should be `"${var.tf}-rg-${count.index}"`.
   - The example CLI command in the comment uses `-var="rg_count=2"` and `azurerm_resource_group.rg[1]`, whereas the file defines variable `tf` and resource `azurerm_resource_group.name`.
2. **`for_each_key_test.tf`**:
   - `name = "var.stname"` passes a literal string instead of referencing the variable—remove the quotes so it reads `name = var.stname`.
   - When referencing a `for_each` resource from another resource, you must specify the key: e.g., `azurerm_resource_group.rg_set1["0"].name` and `azurerm_resource_group.rg_set1["0"].location`.

---

## 🧪 Student Practice Challenges

1. **Extend V2:** Add 2 more filenames to `local_provider_count_V2.tf` and add a `content` attribute that includes `count.index`.
2. **Convert `count` to `for_each`:** Rewrite `local_provider_count_V2.tf` to use `for_each = toset(var.filename)` instead of `count`.
3. **Add a Region:** Add `qa = "North Europe"` to `var.env_locations` in `for_each.tf` and observe in `terraform plan` that existing environments are untouched.
