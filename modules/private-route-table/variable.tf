variable "vpc_id" {
  description = "The ID of the VPC"
  type        = string
}

variable "nat_gateway_id" {
  description = "NAT Gateway ID to route traffic"
  type        = string
}

variable "name" {
  description = "Name tag for the private route table"
  type        = string
}

variable "tags" {
  description = "Additional route table tags"
  type        = map(string)
  default     = {}
}
