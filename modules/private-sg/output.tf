output "security_group_id" {
  description = "ID of the private security group"
  value       = aws_security_group.mac_private_security_group.id
}
