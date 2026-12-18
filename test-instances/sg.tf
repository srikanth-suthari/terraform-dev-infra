# Security Group
resource "aws_security_group" "test" {
    name = "test-instance"
    description = "this is created for testing purpose"
    vpc_id = module.vpc.vpc_id
}

resource "aws_security_group_rule" "bastion_from_internet" {
    type              = "ingress"
    security_group_id = aws_security_group.test.id
    cidr_blocks = ["0.0.0.0/0"]
    from_port         = 22
    protocol          = "tcp"
    to_port           = 22
    description = "SSH from Bastion"
}

