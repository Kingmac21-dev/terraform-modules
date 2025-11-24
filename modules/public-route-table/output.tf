output "route_table_id" {
  description = "ID of the public route table"
  value       = aws_route_table.mac_public_route_table.id
}
