resource "aws_internet_gateway" "mac_internet_gateway" {
  vpc_id = var.vpc_id

  tags = merge(
    {
      Name = var.name
    },
    var.tags
  )
}
