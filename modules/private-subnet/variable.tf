variable "vpc_id" {
  description = "The ID of the VPC where the subnet will be created"
  type        = string
}

variable "cidr_block" {
  description = "CIDR block for the private subnet"
  type        = string
}


variable "name" {
  description = "Name tag for the private subnet"
  type        = string
}

variable "tags" {
  description = "Additional tags to apply"
  type        = map(string)
  default     = {}
}
