# Configuring Databases in database-subnet using terrafaform provisioners and ansible roles
# Provisioning ec2-instance and configuring the mongodb using terraform provisioners - remote-exec
resource "aws_instance" "mongodb" {
    ami = local.ami_id
    instance_type = "t3.micro"
    subnet_id = local.database_subnet_id
    vpc_security_group_ids = [local.mongodb_sg_id]
    tags = merge (
        local.common_tags,
        {
            Name = "${local.common_name_suffix}-mongodb" # roboshop-dev-mongodb
        }
    )
}

resource "terraform_data" "mongodb" {
  # This block will configure the mongodb instance whenever the instances's id gets {changed like recreated}
  triggers_replace = [
    aws_instance.mongodb.id
  ]

  connection {
    type     = "ssh"
    user     = "ec2-user"
    password = "DevOps321"
    # Connecting to the mongodb instance using private ip to configure the instance from remote - like bastion
    host     = aws_instance.mongodb.private_ip
  }

  provisioner "file" {
    source = "bootstrap.sh"
    destination = "/tmp/bootstrap.sh"
  }

  provisioner "remote-exec" {
    inline = [
        "echo Hello, Srikanth..!",
        "chmod +x /tmp/bootstrap.sh",
        "sudo sh /tmp/bootstrap.sh"
    ]
  }
}

# Provisioning ec2-instance and configuring the mongodb using terraform provisioners - remote-exec
resource "aws_instance" "mongodb" {
    ami = local.ami_id
    instance_type = "t3.micro"
    subnet_id = local.database_subnet_id
    vpc_security_group_ids = [local.mongodb_sg_id]
    tags = merge (
        local.common_tags,
        {
            Name = "${local.common_name_suffix}-mongodb" # roboshop-dev-mongodb
        }
    )
}

resource "terraform_data" "mongodb" {
  # This block will configure the mongodb instance whenever the instances's id gets {changed like recreated}
  triggers_replace = [
    aws_instance.mongodb.id
  ]

  connection {
    type     = "ssh"
    user     = "ec2-user"
    password = "DevOps321"
    # Connecting to the mongodb instance using private ip to configure the instance from remote - like bastion
    host     = aws_instance.mongodb.private_ip
  }

  provisioner "file" {
    source = "bootstrap.sh"
    destination = "/tmp/bootstrap.sh"
  }

  provisioner "remote-exec" {
    inline = [
        "echo Hello, Srikanth..!",
        "chmod +x /tmp/bootstrap.sh",
        "sudo sh /tmp/bootstrap.sh"
    ]
  }
}