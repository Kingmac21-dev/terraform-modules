variable "eip_id" {
  description = "Elastic IP ID to attach to NAT Gateway"
  type        = string
}

variable "subnet_id" {
  description = "Public subnet ID where NAT Gateway will be placed"
  type        = string
}

variable "name" {
  description = "Name tag for the NAT Gateway"
  type        = string
}

variable "tags" {
  description = "Additional tags for the NAT Gateway"
  type        = map(string)
  default     = {}
}
