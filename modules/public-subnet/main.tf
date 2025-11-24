resource "aws_subnet" "mac_public_subnet" {
  vpc_id                  = var.vpc_id
  cidr_block              = var.cidr_block
  map_public_ip_on_launch = true

  tags = merge(
    {
      Name = var.name
    },
    var.tags
  )
}
