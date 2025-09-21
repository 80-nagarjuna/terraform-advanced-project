#  Terraform Advanced Project

This project demonstrates advanced Terraform resource concepts by building a multi-region AWS infrastructure.  
It includes VPC, Subnets, Internet Gateway, Route Tables, Security Groups, EC2 instances, and S3 buckets with advanced features like `prevent_destroy`, `for_each`, `count`, `dynamic` blocks, and provider aliasing.

---

## 📂 Project Structure

terraform-advanced-project/
vpc.tf # Creates the VPC
subnets.tf # Public subnets using for_each
routetable.tf # Route tables for internet access
igw.tf # Internet Gateway
security-groups.tf # Security groups with dynamic rules
ec2.tf # EC2 instances using count
s3-bucket.tf # S3 bucket with prevent_destroy
providers.tf # Provider + multi-region config
variables.tf # Input variables
data.tf # Data sources (e.g., AMI lookup)
output.tf # Outputs (IDs, IPs, etc.)
README.md # Project documentation




---

## ⚙️ Features

- **VPC & Networking**
  - Custom VPC with multiple subnets
  - Public subnets using `for_each`
  - Route tables for internet connectivity

- **Compute**
  - EC2 instances created with `count`
  - Uses latest Amazon Linux AMI (via data source)

- **Storage**
  - S3 bucket with `prevent_destroy` lifecycle rule
  - Secondary bucket in another region (multi-region setup)

- **Security**
  - Security Groups using `dynamic` blocks for flexible rules

- **Multi-Region**
  - Secondary AWS provider alias to deploy resources in 2 regions

---

## 🔧 Prerequisites
- [Terraform](https://developer.hashicorp.com/terraform/downloads) v1.5+
- AWS account
- IAM user with programmatic access & permissions (EC2, VPC, S3, IAM, etc.)
- AWS CLI configured (`aws configure`)

---

## 🚀 Usage

1. **Initialize Terraform**

   terraform init

2. **validate the code**
 
   terraform validate

3. **plan infrastructure**

   terraform plan

4. **apply changes**

    terraform apply

5. **destroy infrastructure**

    terraform destroy
