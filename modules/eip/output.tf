output "eip_id" {
  description = "The ID of the Elastic IP"
  value       = aws_eip.mac_eip.id
}

output "public_ip" {
  description = "The public IP of the Elastic IP"
  value       = aws_eip.mac_eip.public_ip
}
