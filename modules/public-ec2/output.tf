output "instance_id" {
  description = "ID of the EC2 instance"
  value       = aws_instance.mac_public_instance.id
}

output "public_ip" {
  description = "Public IP of the EC2 instance"
  value       = aws_instance.mac_public_instance.public_ip
}
