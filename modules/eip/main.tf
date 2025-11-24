resource "aws_eip" "mac_eip" {
  domain = "vpc"  # Correct way for VPC Elastic IP

  tags = var.tags
}
