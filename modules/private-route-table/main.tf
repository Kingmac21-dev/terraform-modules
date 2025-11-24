resource "aws_route_table" "mac_private_route_table" {
  vpc_id = var.vpc_id

  tags = merge(
    {
      Name = var.name
    },
    var.tags
  )
}

resource "aws_route" "private_default_route" {
  route_table_id         = aws_route_table.mac_private_route_table.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = var.nat_gateway_id
}
