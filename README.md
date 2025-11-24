This repository contains Terraform modules used to build a reusable AWS infrastructure.
Each module is designed to be independent, reusable, and easily composable in real-world deployments.

 Modules Included
🔹 1. VPC Module (modules/vpc)

Creates a Virtual Private Cloud with:

Custom CIDR block

Optional tags

Outputs:

vpc_id — ID of the created VPC

 2. Public Subnet Module (modules/public-subnet)

Creates a public subnet inside the VPC.

Features:

Auto-assign public IPs

Automatically selects an availability zone (if not manually set)

Custom tags

Inputs:

Variable	Type	Description
vpc_id	string	VPC ID for the subnet
cidr_block	string	CIDR block for the subnet
name	string	Name tag
tags	map(string)	Optional extra tags

Output:

subnet_id

 3. Private Subnet Module (modules/private-subnet)

Creates a private subnet inside the VPC.

Features:

No public IP assignment

AZ auto-selection (optional)

Custom tags

Inputs:
Same as public subnet.

Output:

subnet_id

 4. Security Group Module (modules/security-group)

Creates a security group with:

Dynamic ingress rules

Dynamic egress rules

Tag support

Inputs:

Variable	Type	Description
name	string	Name of the SG
vpc_id	string	VPC where SG will be created
ingress_rules	list(object)	List of ingress rules
egress_rules	list(object)	List of egress rules
tags	map(string)	Optional tags

Rule Schema:

object({
  from_port   = number
  to_port     = number
  protocol    = string
  cidr_blocks = list(string)
})


Outputs:

security_group_id

5. EC2 Instance Module (modules/ec2)

Deploys an EC2 instance inside a subnet.

Features:

AMI input

Instance type input

Security group attachment

Key pair or EC2 Instance Connect

Custom tags

Inputs include:

Variable	Description
ami_id	Machine image ID
instance_type	EC2 type
subnet_id	Subnet where instance will be placed
security_group_id	Security group
key_name	Optional SSH key

Output:

instance_id

How to Use the Modules (Root Example)
module "vpc" {
  source   = "./modules/vpc"
  cidr_block = "10.0.0.0/16"
}

module "public_subnet" {
  source     = "./modules/public-subnet"
  vpc_id     = module.vpc.vpc_id
  cidr_block = "10.0.1.0/24"
  name       = "mac-public-subnet"
}

Project Structure
├── modules
│   ├── vpc
│   ├── public-subnet
│   ├── private-subnet
│   ├── security-group
│   └── ec2
├── main.tf
├── variables.tf
├── outputs.tf
└── README.md