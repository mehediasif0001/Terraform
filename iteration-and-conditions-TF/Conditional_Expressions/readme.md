```
# 1. Initialize the working directory and download the Azure provider
terraform init

# 2. Format your .tf files cleanly
terraform fmt

# 3. Validate syntax and configuration
terraform validate

# 4. Plan only the basic resource group block
terraform plan -target="azurerm_resource_group.rg"

# 5. Plan only the V2 resource group block
terraform plan -target="azurerm_resource_group.rg-v2"

# 6. Apply the configuration to create resources
terraform apply -target="azurerm_resource_group.rg-v2"

# 7. Clean up all resources when done
terraform destroy
```


---
```
 terraform plan -target="azurerm_resource_group.rg"

 ```



<img width="1466" height="681" alt="image" src="https://github.com/user-attachments/assets/54957683-6b1b-4707-8649-2fe64089dd7e" />

```
 terraform plan -target="azurerm_resource_group.rg-v2"

 ```


<img width="1443" height="706" alt="image" src="https://github.com/user-attachments/assets/8a2e4086-0e26-4206-a3ab-330a38203cbe" />


<img width="1448" height="629" alt="image" src="https://github.com/user-attachments/assets/1e7e56f2-238f-4301-a7a0-e87f1dd8f214" />


---

# Terraform Conditional Expressions

This directory demonstrates how to use **conditional expressions** (`condition ? true_value : false_value`) in Terraform to dynamically create Azure Resource Groups based on environment inputs.

## Directory Structure

| File | Purpose |
| --- | --- |
| [`provider.tf`](./provider.tf) | Configures the `azurerm` provider and authentication settings. |
| [`Conditional_Expressions.tf`](./Conditional_Expressions.tf) | Basic example demonstrating conditional logic with `azurerm_resource_group.rg`. |
| [`conditional_expression_V2.tf`](./conditional_expression_V2.tf) | Extended example creating multiple Azure Resource Groups (`azurerm_resource_group.rg-v2`) dynamically using conditional expressions and iteration (`for_each`). |




