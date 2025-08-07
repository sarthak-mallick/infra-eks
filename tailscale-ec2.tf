resource "aws_instance" "tailscale_instance" {
  ami                         = var.ami_id
  instance_type               = var.ec2_instance_type
  subnet_id                   = aws_subnet.public_subnet[0].id
  vpc_security_group_ids      = [aws_security_group.tailscale_instance_sg.id]
  key_name                    = aws_key_pair.aws_ec2_key.key_name
  associate_public_ip_address = true
  source_dest_check           = false

  user_data = base64encode(<<-EOF
    #!/bin/bash
    sudo tailscale up --authkey=${var.tailscale_key} --accept-routes --advertise-routes=${var.vpc_cidr_range}
  EOF
  )

  lifecycle {
    create_before_destroy = true
  }
  tags = {
    Name = "tailscale-instance"
    Type = "Tailscale"
  }
  depends_on = [aws_eks_cluster.eks_cluster]
}

resource "aws_key_pair" "aws_ec2_key" {
  key_name   = var.ec2_key_name
  public_key = file(var.ec2_key_file)
}