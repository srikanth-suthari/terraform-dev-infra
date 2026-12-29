resource "aws_instance" "bastion" {
    ami = local.ami_id
    instance_type = "t3.micro"
    subnet_id = local.public_subnet_id
    vpc_security_group_ids = [local.bastion_sg_id]
    iam_instance_profile = local.iam_instance_profile      # Attaching the instance profile to EC2 instance

    # Creating the instance with 30GB of disk size instead of 8GB or 10GB (by default aws creates with 8 or 10)
    root_block_device {
    volume_size           = 40    # Size in GiB (e.g., 30 GB instead of default 8 GB)
    volume_type           = "gp3" # gp3 is faster and cheaper than gp2
    delete_on_termination = true
    }

    user_data             = file("/bastion.sh")

    tags = merge (
        local.common_tags,
        {
            Name = "${var.project_name}-${var.environment}-bastion"
        }
    )
}