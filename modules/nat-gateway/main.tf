resource "aws_nat_gateway" "mac_nat_gateway" {
  allocation_id = var.eip_id
  subnet_id     = var.subnet_id

  tags = merge(
    {
      Name = var.name
    },
    var.tags
  )
}
