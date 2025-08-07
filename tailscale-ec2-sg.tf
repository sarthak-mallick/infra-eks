# Security Group for Tailscale EC2 instance
resource "aws_security_group" "tailscale_instance_sg" {
  name        = "${var.vpc_name}-tailscale-instance-sg"
  description = "Security group for Tailscale EC2 instance"
  vpc_id      = aws_vpc.test_vpc.id

  # Allow all outbound traffic
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Allow SSH access (optional - for initial setup)
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] # Restrict this to your IP in production
    description = "SSH access"
  }

  # Allow Tailscale traffic
  ingress {
    from_port   = 41641
    to_port     = 41641
    protocol    = "udp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Tailscale UDP"
  }

  tags = {
    Name = "${var.vpc_name}-tailscale-instance-sg"
  }
}