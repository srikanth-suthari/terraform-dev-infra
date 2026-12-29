resource "aws_instance" "bastion" {
    ami = local.ami_id
    instance_type = "t3.micro"
    subnet_id = local.public_subnet_id
    vpc_security_group_ids = [local.bastion_sg_id]
    iam_instance_profile = local.iam_instance_profile      # Attaching the instance profile to EC2 instance
    tags = merge (
        local.common_tags,
        {
            Name = "${var.project_name}-${var.environment}-bastion"
        }
    )
}