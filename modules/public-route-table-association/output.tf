output "association_id" {
  description = "ID of the route table association"
  value       = aws_route_table_association.mac_public_route_table_association.id
}
