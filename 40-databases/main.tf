# # Configuring Databases in database-subnet using terrafaform provisioners and ansible roles
# # Provisioning ec2-instance and configuring the mongodb using terraform remote-exec provisioner
# resource "aws_instance" "mongodb" {
#     ami = local.ami_id
#     instance_type = "t3.micro"
#     subnet_id = local.database_subnet_id
#     vpc_security_group_ids = [local.mongodb_sg_id]
#     tags = merge (
#         local.common_tags,
#         {
#             Name = "${local.common_name_suffix}-mongodb" # roboshop-dev-mongodb
#         }
#     )
# }

# resource "terraform_data" "mongodb" {
#   # This block will configure the mongodb instance whenever the instances's id gets changed - like recreated
#   triggers_replace = [
#     aws_instance.mongodb.id
#   ]

#   connection {
#     type     = "ssh"
#     user     = "ec2-user"
#     password = "DevOps321"
#     # Connecting to the mongodb instance using private ip to configure the instance from remote - like bastion
#     host     = aws_instance.mongodb.private_ip
#   }

#   provisioner "file" {
#     source = "bootstrap.sh"
#     destination = "/tmp/bootstrap.sh"
#   }

#   provisioner "remote-exec" {
#     inline = [
#         "echo Hello, Srikanth..!",
#         "chmod +x /tmp/bootstrap.sh",
#         "sudo sh /tmp/bootstrap.sh mongodb dev"
#     ]
#   }
# }

# # Provisioning ec2-instance and configuring the redis using terraform remote-exec provisioner
# resource "aws_instance" "redis" {
#     ami = local.ami_id
#     instance_type = "t3.micro"
#     subnet_id = local.database_subnet_id
#     vpc_security_group_ids = [local.redis_sg_id]
#     tags = merge (
#         local.common_tags,
#         {
#             Name = "${local.common_name_suffix}-redis" # roboshop-dev-redis
#         }
#     )
# }

# resource "terraform_data" "redis" {
#   # This block will configure the redis instance whenever the instances's id gets changed - like recreated
#   triggers_replace = [
#     aws_instance.redis.id
#   ]

#   connection {
#     type     = "ssh"
#     user     = "ec2-user"
#     password = "DevOps321"
#     # Connecting to the redis instance using private ip to configure the instance from remote - like bastion
#     host     = aws_instance.redis.private_ip
#   }

#   provisioner "file" {
#     source = "bootstrap.sh"
#     destination = "/tmp/bootstrap.sh"
#   }

#   provisioner "remote-exec" {
#     inline = [
#         "echo Hello, Srikanth..!",
#         "chmod +x /tmp/bootstrap.sh",
#         "sudo sh /tmp/bootstrap.sh redis dev"
#     ]
#   }
# }

# # Provisioning ec2-instance and configuring the rabbitmq using terraform remote-exec provisioner
# resource "aws_instance" "rabbitmq" {
#     ami = local.ami_id
#     instance_type = "t3.micro"
#     subnet_id = local.database_subnet_id
#     vpc_security_group_ids = [local.rabbitmq_sg_id]
#     tags = merge (
#         local.common_tags,
#         {
#             Name = "${local.common_name_suffix}-rabbitmq" # roboshop-dev-rabbitmq
#         }
#     )
# }

# resource "terraform_data" "rabbitmq" {
#   # This block will configure the rabbitmq instance whenever the instances's id gets changed - like recreated
#   triggers_replace = [
#     aws_instance.rabbitmq.id
#   ]

#   connection {
#     type     = "ssh"
#     user     = "ec2-user"
#     password = "DevOps321"
#     # Connecting to the rabbitmq instance using private ip to configure the instance from remote - like bastion
#     host     = aws_instance.rabbitmq.private_ip
#   }

#   provisioner "file" {
#     source = "bootstrap.sh"
#     destination = "/tmp/bootstrap.sh"
#   }

#   provisioner "remote-exec" {
#     inline = [
#         "echo Hello, Srikanth..!",
#         "chmod +x /tmp/bootstrap.sh",
#         "sudo sh /tmp/bootstrap.sh rabbitmq dev"
#     ]
#   }
# }

# Provisioning ec2-instance and configuring the mysql using terraform remote-exec provisioner
resource "aws_instance" "mysql" {
    ami = local.ami_id
    instance_type = "t3.micro"
    subnet_id = local.database_subnet_id
    vpc_security_group_ids = [local.mysql_sg_id]
    # to attach the role to an instnace data.aws_iam_instance_profile.existing_profile.name
    # The below arguement will attach the instance profile to the mysql instance to access the password
    iam_instance_profile = aws_iam_instance_profile.mysql_profile.name
    tags = merge (
        local.common_tags,
        {
            Name = "${local.common_name_suffix}-mysql" # roboshop-dev-mysql
        }
    )
}

resource "terraform_data" "mysql" {
  # This block will configure the mysql instance whenever the instances's id gets changed - like recreated
  triggers_replace = [
    aws_instance.mysql.id
  ]

  connection {
    type     = "ssh"
    user     = "ec2-user"
    password = "DevOps321"
    # Connecting to the mysql instance using private ip to configure the instance from remote - like bastion
    host     = aws_instance.mysql.private_ip
  }

  provisioner "file" {
    source = "bootstrap.sh"
    destination = "/tmp/bootstrap.sh"
  }

  provisioner "remote-exec" {
    inline = [
        "echo Hello, Srikanth..!",
        "chmod +x /tmp/bootstrap.sh",
        "sudo sh /tmp/bootstrap.sh mysql dev"
    ]
  }
}