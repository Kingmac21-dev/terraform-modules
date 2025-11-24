output "igw_id" {
  description = "The ID of the Internet Gateway"
  value       = aws_internet_gateway.mac_internet_gateway.id
}
