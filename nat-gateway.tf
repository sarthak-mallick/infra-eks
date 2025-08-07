# NAT Gateway for private subnets (required for EKS nodes to pull images)
resource "aws_eip" "nat_gateway_eip" {
  domain = "vpc"
  tags = {
    Name = "${var.vpc_name}-nat-gateway-eip"
  }
}

resource "aws_nat_gateway" "nat_gateway" {
  allocation_id = aws_eip.nat_gateway_eip.id
  subnet_id     = aws_subnet.public_subnet[0].id # Use first public subnet

  depends_on = [aws_internet_gateway.internet_gateway]

  tags = {
    Name = "${var.vpc_name}-nat-gateway"
  }
}

# Update private route table to use NAT Gateway
resource "aws_route" "private_nat_route" {
  route_table_id         = aws_route_table.private_route_table.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.nat_gateway.id
}