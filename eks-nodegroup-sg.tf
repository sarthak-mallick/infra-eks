# Security Group for EKS Node Group
resource "aws_security_group" "eks_node_group_sg" {
  name        = "${var.vpc_name}-eks-node-group-sg"
  description = "Security group for EKS node group"
  vpc_id      = aws_vpc.test_vpc.id

  # Allow all outbound traffic
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Allow nodes to communicate with each other
  ingress {
    from_port = 0
    to_port   = 65535
    protocol  = "tcp"
    self      = true
  }

  # Allow pods to communicate with cluster API server
  ingress {
    from_port       = 443
    to_port         = 443
    protocol        = "tcp"
    security_groups = [aws_security_group.eks_cluster_sg.id]
  }

  # Allow cluster API server to communicate with node groups
  ingress {
    from_port       = 1025
    to_port         = 65535
    protocol        = "tcp"
    security_groups = [aws_security_group.eks_cluster_sg.id]
  }

  tags = {
    Name = "${var.vpc_name}-eks-node-group-sg"
  }
}