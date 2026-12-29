resource "aws_instance" "bastion" {
    ami = local.ami_id
    instance_type = "t3.micro"
    subnet_id = local.public_subnet_id
    vpc_security_group_ids = [local.bastion_sg_id]
    iam_instance_profile = aws_iam_instance_profile.bastion_instance_profile.name
    tags = merge (
        local.common_tags,
        {
            Name = "${var.project_name}-${var.environment}-bastion"
        }
    )
}