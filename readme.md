

# Terraform Learning & Practice 🚀

A hands-on repository documenting my daily journey learning **Terraform (HCL)** — covering core concepts, providers, loops, conditionals, and Infrastructure as Code (IaC) fundamentals.

![Language](https://img.shields.io/badge/Language-HCL%20100%25-7B42BC?logo=terraform&logoColor=white)
![Status](https://img.shields.io/badge/Status-Active%20Learning-brightgreen)

---
---

## 📚 Guides & Resources (Read, Setup & Start)

- **[How to Set Up & Auth Terraform with Azure (Step-by-Step Guide)](https://lnkd.in/p/gpb9aTqj)** — Install Terraform and configure authentication with Microsoft Azure.
- **[One Click to Provision, Govern, and Destroy Azure Infrastructure with Terraform](https://lnkd.in/p/gYczdHpS)** — End-to-end workflow for provisioning, governing, and tearing down Azure infrastructure.
- **[Terraform Variables and Data Types: From Beginner to Advanced](https://medium.com/@mehediasif0001/terraform-variables-and-data-types-from-beginner-to-advanced-dee2ad7be2a9)** — Deep dive into HCL variables, input/output handling, and data types.

---
---

## 📁 Repository Structure

| Directory | Description |
| --- | --- |
| [`terraform-file/`](./terraform-file) | Initial Terraform configuration (`main.tf`) experimenting with Local and Random providers. |
| [`terraform-day-1/`](./terraform-day-1) | Day 1 fundamentals and starter Terraform exercises. |
| [`terraform-day-2/`](./terraform-day-2) | Day 2 configurations building on core Terraform concepts. |
| [`iteration-and-conditions-TF/`](./iteration-and-conditions-TF) | Practice configurations for Terraform loops (`count`, `for_each`) and conditional expressions. |
| [`Conditional_Expressions/`](./Conditional_Expressions) | Hands-on examples using conditional expressions in Terraform (`condition ? true_val : false_val`). |
| [`dynamic_block/`](./dynamic_block) | Side-by-side comparison of configuring nested blocks (e.g., NSG rules) with and without `dynamic` blocks. |
| [`import-TF/`](./import-TF) | Practice importing existing infrastructure into Terraform state using `import` blocks. |
| [`Learn_Modules_TF/`](./Learn_Modules_TF) | Learning and structuring reusable Terraform modules. |
| [`terraform-debug/`](./terraform-debug) | Debugging Terraform workflows, logs, and troubleshooting exercises. |
---

## 🛠️ Prerequisites

Before running any configuration in this repository, make sure you have the following installed:

- [Terraform](https://developer.hashicorp.com/terraform/downloads)
- Git


## Initialize, plan, and apply: 
```

terraform init
terraform plan
terraform apply

```
## Clean up resources (when finished):


```

terraform destroy

```

👤 Author
Md Mehedi Hasan Asif
---

