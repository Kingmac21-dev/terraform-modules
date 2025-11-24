output "security_group_id" {
  description = "ID of the public security group"
  value       = aws_security_group.mac_public_security_group.id
}
