# Enabling SSH connectivity to bastion host from the internet ["0.0.0.0/0"]
resource "aws_vpc_security_group_ingress_rule" "internet-to-bastion" {
  security_group_id            = local.bastion_sg_id
  cidr_ipv4                    = "0.0.0.0/0"
  from_port                    = 22
  to_port                      = 22
  ip_protocol                  = "tcp"
  description                  = "SSH from Internet to Bastion Host"

  tags = {
    Name = "internet-to-bastion"
  }
}

