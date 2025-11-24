output "association_id" {
  description = "The ID of the private route table association"
  value       = aws_route_table_association.mac_private_route_table_association.id
}
