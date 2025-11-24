provider "aws" {
  region     = ""
  access_key = ""
  secret_key = ""
}

# VPC
module "vpc" {
  source = "./modules/vpc"

  cidr_block = "10.0.0.0/16"
  name       = "mac-vpc"

  tags = {
  Name = "mac-vpc"
}
}

# Internet Gateway
module "igw" {
  source = "./modules/internet-gateway"

  vpc_id = module.vpc.vpc_id
  name   = "mac-igw"

  tags = {
  Name = "mac-igw"
}
}

# Public Subnet
module "public_subnet" {
  source            = "./modules/public-subnet"
  vpc_id            = module.vpc.vpc_id
  cidr_block        = "10.0.1.0/24"
  name              = "mac-public-subnet"

  tags = {
  Name = "mac-public-subnet"
}
}

# Private Subnet
module "private_subnet" {
  source            = "./modules/private-subnet"
  vpc_id            = module.vpc.vpc_id
  cidr_block        = "10.0.2.0/24"

  name              = "mac-private-subnet"

  tags = {
  Name = "mac-private-subnet"
}
}

# Public Route Table
module "public_route_table" {
  source = "./modules/public-route-table"

  vpc_id = module.vpc.vpc_id
  igw_id = module.igw.igw_id
  name   = "public-route-table"

  tags = {}
}

# Public Route Table Association
module "public_route_association" {
  source         = "./modules/public-route-table-association"
  subnet_id      = module.public_subnet.subnet_id
  route_table_id = module.public_route_table.route_table_id
}

# Elastic IP for NAT
module "eip" {
  source = "./modules/eip"

  tags = {}
}

# NAT Gateway
module "nat_gateway" {
  source    = "./modules/nat-gateway"
  eip_id    = module.eip.eip_id
  subnet_id = module.public_subnet.subnet_id
  name      = "mac-nat-gateway"

  tags = {}
}

# Private Route Table
module "private_route_table" {
  source         = "./modules/private-route-table"
  vpc_id         = module.vpc.vpc_id
  nat_gateway_id = module.nat_gateway.nat_gateway_id
  name           = "mac-private-route-table"

  tags = {}
}

# Private Route Table Association
module "private_route_association" {
  source         = "./modules/private-route-table-association"
  subnet_id      = module.private_subnet.subnet_id
  route_table_id = module.private_route_table.route_table_id
}

# Public Security Group
module "public_sg" {
  source      = "./modules/public-sg"
  vpc_id      = module.vpc.vpc_id
  name        = "mac-public-sg"
  description = "Public SG allowing HTTP and SSH"

  ingress_rules = [
    {
      from_port   = 80
      to_port     = 80
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    },
    {
      from_port   = 22
      to_port     = 22
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    }
  ]

  egress_rules = [
    {
      from_port   = 0
      to_port     = 0
      protocol    = "-1"
      cidr_blocks = ["0.0.0.0/0"]
    }
  ]

  tags = {}
}

# Private Security Group
module "private_sg" {
  source      = "./modules/private-sg"
  vpc_id      = module.vpc.vpc_id
  name        = "PRIVATE_SG_NAME"
  description = "DESCRIPTION"

 egress_rules = [
    {
      from_port   = 0
      to_port     = 0
      protocol    = "-1"
      cidr_blocks = ["0.0.0.0/0"]
    }
  ]


  tags = {}
}

# Public EC2
module "public_ec2" {
  source             = "./modules/public-ec2"
  ami                = "ami-020cba7c55df1f615"
  instance_type      = "t2.micro"
  subnet_id          = module.public_subnet.subnet_id
  security_group_ids = [module.public_sg.security_group_id]
  key_name           = "mac-keypair"
  name               = "mac-public-instance"

  tags = {}
}

# Private EC2
module "private_ec2" {
  source             = "./modules/private-ec2"
  ami                = "ami-020cba7c55df1f615"
  instance_type      = "t2.micro"
  subnet_id          = module.private_subnet.subnet_id
  security_group_ids = [module.private_sg.security_group_id]
  key_name           = "mac-keypair"
  name               = "mac-private-instance"

  tags = {}
}
