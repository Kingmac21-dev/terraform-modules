resource "aws_security_group" "mac_private_security_group" {
  name        = var.name
  description = var.description
  vpc_id      = var.vpc_id

  tags = merge(
    {
      Name = var.name
    },
    var.tags
  )
}

# Only egress rules (allow outbound traffic)
resource "aws_security_group_rule" "egress" {
  for_each = { for i, rule in var.egress_rules : i => rule }

  type              = "egress"
  from_port         = each.value.from_port
  to_port           = each.value.to_port
  protocol          = each.value.protocol
  cidr_blocks       = each.value.cidr_blocks
  security_group_id = aws_security_group.mac_private_security_group.id
}
