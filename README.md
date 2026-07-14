# Terraform AWS Infrastructure Basics

## Project Overview

This project demonstrates how to provision AWS infrastructure using Terraform as an Infrastructure as Code (IaC) tool.

Instead of manually creating resources through the AWS Management Console, Terraform was used to define, create, and manage AWS resources through configuration files.

The project provisions:

- Three AWS IAM users.
- One Amazon S3 bucket.
- S3 bucket versioning.
- S3 bucket tags.

The goal of this project is to demonstrate the fundamentals of Terraform, AWS resource provisioning, and Infrastructure as Code practices.

---

## Project Objectives

The objectives of this project are:

- Learn how to configure Terraform with the AWS provider.
- Use Terraform configuration files to define AWS resources.
- Provision IAM users using Terraform.
- Create and configure an S3 bucket using Terraform.
- Enable S3 bucket versioning.
- Apply tags to AWS resources.
- Manage infrastructure changes through Terraform commands.
- Store the completed Terraform project in GitHub.

----

# Stage 2: Architecture Overview

## Infrastructure Architecture

This project uses Terraform as an Infrastructure as Code (IaC) tool to communicate with AWS and provision cloud resources.

The architecture flow is:

```text
Developer
    |
    |
Terraform Configuration Files
(main.tf, providers.tf, variables.tf)
    |
    |
Terraform CLI
(terraform init, terraform plan, terraform apply)
    |
    |
AWS Provider
(hashicorp/aws)
    |
    |
AWS Cloud Infrastructure
    |
    ├── IAM Users
    │       ├── developer1
    │       ├── developer2
    │       └── developer3
    │
    └── Amazon S3 Bucket
            ├── Bucket Versioning Enabled
            └── Resource Tags Added
```

---

## Architecture Explanation

### Developer

The developer writes Terraform configuration files that define the desired AWS infrastructure.

The configuration files describe what resources should exist without manually creating them through the AWS Management Console.

⸻

### Terraform Configuration Files

Terraform uses configuration files written in HashiCorp Configuration Language (HCL).

The main configuration files used in this project are:

| File | Purpose |
|------|---------|
| `providers.tf` | Configures Terraform and the AWS provider |
| `main.tf` | Defines AWS resources to be created |
| `variables.tf` | Stores configurable values for Terraform |
| `outputs.tf` | Defines values Terraform can display after deployment |
| `.gitignore` | Prevents sensitive and generated Terraform files from being uploaded to GitHub |
| `README.md` | Documents the project and implementation steps |

---

### Terraform CLI

Terraform CLI is used to manage the infrastructure lifecycle.

The main commands used in this project are:

| Command | Purpose |
|---------|---------|
| `terraform init` | Initializes the Terraform project and downloads required providers |
| `terraform fmt` | Formats Terraform configuration files |
| `terraform validate` | Checks whether the Terraform configuration is valid |
| `terraform plan` | Shows the resources Terraform will create or modify |
| `terraform apply` | Creates the defined AWS resources |
| `terraform state list` | Displays resources managed by Terraform |

---

### AWS Provider

The AWS provider allows Terraform to communicate with AWS services.

The provider used in this project is:
```text
hashicorp/aws
``` 
The AWS region configured for this project is:
```text
us-east-1
```

---

### AWS Resources Created

Terraform provisioned the following resources:

| Resource | Name | Purpose |
|----------|------|---------|
| IAM User | developer1 | First development user account |
| IAM User | developer2 | Second development user account |
| IAM User | developer3 | Third development user account |
| S3 Bucket | eniola-terraform-tf-bucket-14072026 | Stores cloud objects and demonstrates S3 provisioning |
| S3 Bucket Versioning | Enabled | Maintains multiple versions of objects stored in the bucket |

----

# Stage 3: Project Setup and Terraform Installation

## Creating the Terraform Project Directory

The Terraform project was created locally on the developer machine.

A dedicated project directory was created to store all Terraform configuration files.

```bash
mkdir terraform-aws-infrastructure-basics
cd terraform-aws-infrastructure-basics
```
The project directory became the working environment where Terraform commands were executed.

⸻

### Verifying Terraform Installation

Terraform was installed and verified before creating the AWS infrastructure.

The Terraform installation was checked using:
```bash
terraform version
```
The command confirmed that Terraform was available and ready to use.

⸻

### Verifying AWS CLI Installation

The AWS Command Line Interface (AWS CLI) was required because Terraform uses AWS credentials to communicate with AWS services.

The AWS CLI installation was verified using:
```bash
aws --version
```
The command confirmed that AWS CLI was installed successfully.

⸻

### Configuring AWS Credentials

Terraform requires authentication credentials to create and manage AWS resources.

AWS credentials were configured using:
```bash
aws configure
```
The following information was provided:
```text
AWS Access Key ID
AWS Secret Access Key
Default region name: us-east-1
Default output format: json
```
After configuration, the credentials were verified using:
```bash
aws configure list
```

----

Verifying AWS Identity

The AWS identity being used by Terraform was confirmed using AWS Security Token Service (STS).

Command used:
```bash
aws sts get-caller-identity
```
This command verified:
	•	The AWS account being accessed.
	•	The IAM user Terraform was using.
	•	That authentication was successful.

⸻

### Creating Terraform Configuration Files

The required Terraform project files were created.

The final project structure was:
```text
terraform-aws-infrastructure-basics/
│
├── main.tf
├── providers.tf
├── variables.tf
├── outputs.tf
├── .gitignore
└── README.md
```

----

### Initializing Terraform

Terraform was initialized using:
```bash
terraform init
```
This command:
	•	Downloaded the required AWS provider.
	•	Created the Terraform working directory.
	•	Prepared the project for infrastructure deployment.

Successful initialization displayed:
```text
Terraform has been successfully initialized!
```

---

## Stage 3 Summary

At the end of this stage:
	•	Terraform was installed and verified.
	•	AWS CLI was installed and configured.
	•	AWS credentials were successfully connected to Terraform.
	•	The Terraform project directory was created.
	•	The required Terraform configuration files were prepared.
	•	Terraform was initialized successfully.

----

# Stage 4: Configuring the AWS Provider

## Creating the AWS Provider Configuration

Terraform requires a provider to communicate with external platforms.

For this project, the AWS provider from HashiCorp was configured to allow Terraform to create and manage AWS resources.

The AWS provider configuration was added to the `providers.tf` file.

```hcl
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  required_version = ">= 1.0"
}

provider "aws" {
  region = "us-east-1"
}
```

---

## Provider Configuration Explanation

### Terraform Block

The terraform block defines Terraform settings and required providers.
```hcl
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}
```
This configuration tells Terraform:
	•	Use the official AWS provider from HashiCorp.
	•	Download a compatible version from the Terraform Registry.
	•	Restrict the provider version to the 6.x release series.

⸻

### AWS Provider Details

The AWS provider connects Terraform to AWS.

Configuration used:
```hcl
provider "aws" {
  region = "us-east-1"
}
```
The configured region was:
```text
us-east-1
```
This means all regional AWS resources created by Terraform will be provisioned in the US East (N. Virginia) region.

⸻

### Provider Requirements

The project used the following Terraform provider requirements:
```text
Provider:
hashicorp/aws

Version:
6.x

Cloud Platform:
Amazon Web Services (AWS)

Region:
us-east-1
```

---

### Initializing the AWS Provider

After creating the provider configuration, Terraform was initialized again.

Command used:
```bash
terraform init
```
During initialization, Terraform:
	•	Downloaded the AWS provider plugin.
	•	Verified the provider version.
	•	Prepared the project for AWS resource creation.

Successful initialization confirmed that Terraform could communicate with the AWS provider.

⸻

## Stage 4 Summary

At the end of this stage:
	•	The AWS provider was configured successfully.
	•	Terraform was connected to Amazon Web Services.
	•	The provider version was pinned to a compatible 6.x version.
	•	The AWS deployment region was configured as us-east-1.
	•	Terraform was ready to provision AWS infrastructure.

----

# Stage 5: Creating AWS IAM Users

## Objective

The first AWS resources created in this project were three IAM users.

Terraform was used to create the users instead of manually creating them through the AWS Management Console.

The required IAM users were:

- developer1
- developer2
- developer3

---

## Creating IAM User Resources

The IAM user resources were defined inside the `main.tf` file.

The following Terraform configuration was added:

```hcl
resource "aws_iam_user" "developer1" {
  name = "developer1"
}

resource "aws_iam_user" "developer2" {
  name = "developer2"
}

resource "aws_iam_user" "developer3" {
  name = "developer3"
}
```

---

### Understanding the Terraform Resource Block

Each Terraform resource follows this structure:
```hcl
resource "resource_type" "resource_name" {
  argument = value
}
```

Example:
```hcl
resource "aws_iam_user" "developer1" {
  name = "developer1"
}
```

Explanation:
```text
resource:
Defines an AWS object that Terraform will create or manage.

aws_iam_user:
The AWS resource type being created.

developer1:
The Terraform internal name used to reference this resource.

name:
The actual IAM username created inside AWS.
```

---

### Terraform Resource Mapping

The Terraform configuration created the following AWS resources:

| Terraform Resource | AWS Resource | Created Name |
|--------------------|--------------|--------------|
| aws_iam_user.developer1 | IAM User | developer1 |
| aws_iam_user.developer2 | IAM User | developer2 |
| aws_iam_user.developer3 | IAM User | developer3 |

---

### Reviewing the Infrastructure Plan

Before creating the resources, Terraform was used to preview the changes.

Command used:
```bash
terraform plan
```
Terraform analyzed the configuration and displayed the resources that would be created.

The expected result was:
```text
Plan: 3 to add, 0 to change, 0 to destroy.
```

---

### Applying the IAM User Configuration

After reviewing the Terraform plan, the resources were created using:
```bash 
terraform apply
```
Terraform requested confirmation before making changes.

The deployment was approved by entering:
```text
yes
```
Terraform then communicated with AWS and created the IAM users.

### Screenshot
![Terraform Apply](screenshots/terraform_apply.png)

⸻

### Verifying IAM User Creation

The created IAM users were verified using the AWS Management Console.

Navigation:
```text
AWS Console
    ↓
IAM
    ↓
Users
```
The following users were confirmed:
```text
developer1

developer2

developer3
```

### Screenshot
![IAM Users on Console](screenshots/IAM_users_on_console.png)
---

### Terraform State Verification

Terraform tracks created resources using its state file.

The created resources were verified using:
```bash
terraform state list
```

The output showed:
```text
aws_iam_user.developer1

aws_iam_user.developer2

aws_iam_user.developer3
```

This confirmed that Terraform was managing the IAM users successfully.

### Screenshot
![IAM Users on Terminal](screenshots/IAM_users_on_terminal.png)

⸻

## Stage 5 Summary

At the end of this stage:
	•	Three IAM users were defined using Terraform.
	•	Terraform successfully created the IAM users in AWS.
	•	The resources were verified through the AWS Console.
	•	Terraform state tracking confirmed ownership of the created resources.


----

# Stage 6: Creating and Configuring the S3 Bucket

## Objective

The next AWS resource provisioned using Terraform was an Amazon S3 bucket.

The S3 bucket was created to demonstrate how Terraform can manage AWS storage resources through Infrastructure as Code.

The requirements for the S3 bucket were:

- The bucket name must be globally unique.
- Bucket versioning must be enabled.
- Required tags must be added.

---

## Creating the S3 Bucket Resource

The S3 bucket resource was defined inside the `main.tf` file.

The following Terraform configuration was added:

```hcl
resource "aws_s3_bucket" "development_bucket" {
  bucket = "eniola-terraform-tf-bucket-14072026"

  tags = {
    Environment = "Development"
    Owner       = "Eniola"
  }
}
```

---

### Understanding the S3 Bucket Resource Block

The Terraform resource block follows this structure:
```hcl
resource "resource_type" "resource_name" {
  argument = value
}
```

Example:
```hcl
resource "aws_s3_bucket" "development_bucket" {
  bucket = "eniola-terraform-tf-bucket-14072026"
}
```

Explanation:
```text
resource:
Defines an AWS resource managed by Terraform.

aws_s3_bucket:
The AWS resource type representing an Amazon S3 bucket.

development_bucket:
The Terraform internal name used to reference this bucket.

bucket:
The actual S3 bucket name created in AWS.
```

---

### S3 Bucket Naming Requirement

Amazon S3 bucket names must be globally unique across all AWS accounts.

This means another AWS user cannot already have the same bucket name.

The bucket created in this project was:
```text
eniola-terraform-tf-bucket-14072026
```

The naming format used was:
```text
username-project-purpose-date
```
This helps reduce the possibility of name conflicts.

⸻

### Adding Required Tags

Tags were added to the S3 bucket to provide metadata about the resource.

The required tags were:
```text
Environment = Development

Owner = Eniola
```

The final Terraform configuration:
```text
tags = {
  Environment = "Development"
  Owner       = "Eniola"
}
```

Tags are useful for:
	•	Resource identification.
	•	Cost tracking.
	•	Environment management.
	•	Organization of cloud resources.

⸻

### Creating the S3 Bucket

Before creating the bucket, Terraform was used to review the planned changes.

Command:
```bash
terraform plan
```
Terraform displayed that the S3 bucket would be created.

The deployment was then executed using:
```bash
terraform apply
```
Terraform created the S3 bucket successfully.

⸻

### Verifying S3 Bucket Creation

The S3 bucket was verified through the AWS Management Console.

Navigation:
```text
AWS Console
    ↓
S3
    ↓
Buckets
```

The created bucket was visible:
```text
eniola-terraform-tf-bucket-14072026
```

### Screenshot
![S3 Bucket on Console](screenshots/S3Bucket_on_Console.png)

---

### Terraform State Verification

The created S3 bucket was confirmed in Terraform state.

Command used:
```bash
terraform state list
```

The output included:
```text
aws_s3_bucket.development_bucket
```
This confirmed that Terraform was managing the S3 bucket.

### Screenshot
![IAM Users on Terminal](screenshots/IAM_users_on_terminal.png)

⸻

## Stage 6 Summary

At the end of this stage:
	•	An Amazon S3 bucket was created using Terraform.
	•	A globally unique bucket name was used.
	•	Required resource tags were added.
	•	The S3 bucket was successfully provisioned in AWS.
	•	Terraform state tracking confirmed that the bucket was managed by Terraform.


----

# Stage 7: Enabling S3 Bucket Versioning and Verifying Resource Configuration

## Objective

Amazon S3 bucket versioning was enabled to maintain multiple versions of objects stored inside the bucket.

Versioning helps protect data by allowing previous versions of files to be restored after accidental deletion or modification.

---

## Creating the S3 Bucket Versioning Resource

The S3 bucket versioning configuration was added to the `main.tf` file.

The following Terraform configuration was created:

```hcl
resource "aws_s3_bucket_versioning" "development_bucket_versioning" {
  bucket = aws_s3_bucket.development_bucket.id

  versioning_configuration {
    status = "Enabled"
  }
}
```

---

### Understanding the Versioning Resource Block

The Terraform resource block:
```hcl
resource "aws_s3_bucket_versioning" "development_bucket_versioning" {
  bucket = aws_s3_bucket.development_bucket.id

  versioning_configuration {
    status = "Enabled"
  }
}
```

Explanation:
```text
resource:
Defines an AWS resource managed by Terraform.

aws_s3_bucket_versioning:
The AWS resource type used to configure S3 bucket versioning.

development_bucket_versioning:
The Terraform internal name used to reference this configuration.

bucket:
References the S3 bucket created earlier.

status:
Defines whether versioning is enabled or disabled.
```

---

### Referencing Existing Terraform Resources

Terraform allows resources to reference other resources using their Terraform names.

The following reference was used:
```hcl
aws_s3_bucket.development_bucket.id
```

This means:
```text
Use the ID of the S3 bucket created by the aws_s3_bucket resource.
```

This creates a dependency between the resources.

Terraform understands that:
```text
Create S3 Bucket
        |
        |
Enable Versioning
```
The bucket must exist before versioning can be applied.

⸻

### Applying the Versioning Configuration

After adding the versioning resource, Terraform was used to apply the changes.

The configuration was reviewed using:
```bash
terraform plan
```
Terraform displayed that the bucket versioning resource would be created.

The changes were applied using:
```bash
terraform apply
```
The deployment completed successfully.

⸻

### Verifying S3 Bucket Versioning

The bucket versioning configuration was verified through the AWS Management Console.

Navigation:
```text
AWS Console
    ↓
S3
    ↓
Buckets
    ↓
eniola-terraform-tf-bucket-14072026
    ↓
Properties
    ↓
Bucket Versioning
```

The bucket displayed:
```text
Bucket Versioning:

Enabled
```

### Screenshot
![S3 Bucket on Versioning Console](screenshots/S3Bucket_versioning_on_Console.png)

---

### Verifying S3 Bucket Tags

The S3 bucket tags were also verified through the AWS Management Console.

Navigation:
```text
AWS Console
    ↓
S3
    ↓
Buckets
    ↓
eniola-terraform-tf-bucket-14072026
    ↓
Properties
    ↓
Tags
```

The following tags were confirmed:
```text
Environment = Development

Owner = Eniola
```

### Screenshot
![S3 Bucket tags on Console](screenshots/S3Bucket_tags.png)

---

### Terraform State Verification

The Terraform state was checked to confirm that the S3 bucket versioning resource was being managed.

Command used:
```bash
terraform state list
```

The output included:
```text
aws_s3_bucket.development_bucket

aws_s3_bucket_versioning.development_bucket_versioning
```
This confirmed that both the S3 bucket and its versioning configuration were tracked by Terraform.


### Screenshot
![IAM Users on Terminal](screenshots/IAM_users_on_terminal.png)


⸻

## Stage 7 Summary

At the end of this stage:
	•	S3 bucket versioning was enabled using Terraform.
	•	The S3 bucket was verified through the AWS Console.
	•	Required bucket tags were confirmed.
	•	Terraform successfully tracked the bucket versioning resource.





























