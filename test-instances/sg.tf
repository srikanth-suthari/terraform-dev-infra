# Security Group
resource "aws_security_group" "bastion" {
    name = "${var.project_name}-${var.environment}-bastion_sg"
    description = "This sg is created for bastion"
    vpc_id = module.vpc.vpc_id
}

resource "aws_security_group_rule" "internet-to-bastion" {
    type              = "ingress"
    security_group_id = aws_security_group.bastion.id
    cidr_blocks       = ["0.0.0.0/0"]
    from_port         = 22
    protocol          = "tcp"
    to_port           = 22
    description = "SSH to Bastion Host"
}