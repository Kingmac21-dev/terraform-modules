variable "vpc_id" {
  description = "The ID of the VPC"
  type        = string
}

variable "igw_id" {
  description = "Internet Gateway ID for routing"
  type        = string
}

variable "name" {
  description = "Name tag for the route table"
  type        = string
}

variable "tags" {
  description = "Additional route table tags"
  type        = map(string)
  default     = {}
}
