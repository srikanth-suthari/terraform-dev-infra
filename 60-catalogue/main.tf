resource "aws_instance" "catalogue" {
    ami = local.ami_id
    instance_type = "t3.micro"
    subnet_id = local.private_subnet_id
    vpc_security_group_ids = [local.catalogue_sg_id]
    # iam_instance_profile = local.iam_instance_profile  # Attaching the instance profile to EC2 instance

    tags = merge (
        local.common_tags,
        {
            Name = "${var.project_name}-${var.environment}-catalogue"
        }
    )
}

# Connect to instance using remote-exec provisioner through terraform_data
resource "terraform_data" "catalogue" {
  triggers_replace = [
    aws_instance.catalogue.id
  ]

  connection {
    type     = "ssh"
    user     = "ec2-user"
    password = "DevOps321"
    host     = aws_instance.catalogue.private_ip
  }

  # terraform copies this file to catalogue server
  provisioner "file" {
    source = "catalogue.sh"
    destination = "/tmp/catalogue.sh"
  }

  provisioner "remote-exec" {
    inline = [
        "echo >> 10.0.21.125    mongodb-dev.srikanth-suthari.me",
        "chmod +x /tmp/catalogue.sh",
        # "sudo sh /tmp/catalogue.sh"
        "sudo sh /tmp/catalogue.sh catalogue ${var.environment}"
    ]
  }
}

resource "aws_ec2_instance_state" "catalogue" {
    instance_id = aws_instance.catalogue.id
    state       = "stopped" # Change to "running" to start it back up
    depends_on  = [terraform_data.catalogue]
}

resource "aws_ami_from_instance" "catalogue" {
    name               = "${local.common_name_suffix}-catalogue-ami"
    source_instance_id = aws_instance.catalogue.id
    depends_on         = [aws_ec2_instance_state.catalogue]
    tags = merge (
        local.common_tags,
        {
            Name = "${var.project_name}-${var.environment}-catalogue"
        }
    )
}