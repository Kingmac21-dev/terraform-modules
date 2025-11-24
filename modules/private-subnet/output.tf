output "subnet_id" {
  description = "The ID of the private subnet"
  value       = aws_subnet.mac_private_subnet.id
}
