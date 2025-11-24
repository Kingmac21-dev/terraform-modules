resource "aws_vpc" "mac_vpc" {
  cidr_block = var.cidr_block

  tags = merge(
    {
      Name = var.name
    },
    var.tags
  )
}
