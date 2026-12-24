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

# These are Databases which are used in our RoboShop-Project
# The source will be the bastion sg_id(bastion security group id)
# The mongodb accepts the incoming traffic only from bastion sg_id on SSH protocol and 22 port
# From bastion to mongodb instances on SSH protocol and port 22
resource "aws_vpc_security_group_ingress_rule" "bastion-to-mongodb" {
  security_group_id            = local.mongodb_sg_id
  referenced_security_group_id = local.bastion_sg_id
  from_port                    = 22
  to_port                      = 22
  ip_protocol                  = "tcp"
  description                  = "SSH from Bastion to Mongodb"

  tags = {
    Name = "bastion-to-mongodb"
  }
}

# From bastion to redis on SSH protocol and port 22
resource "aws_vpc_security_group_ingress_rule" "bastion-to-redis" {
  security_group_id            = local.redis_sg_id
  referenced_security_group_id = local.bastion_sg_id
  from_port                    = 22
  to_port                      = 22
  ip_protocol                  = "tcp"
  description                  = "SSH from Bastion to Redis"

  tags = {
    Name = "bastion-to-redis"
  }
}

# From bastion to mysql on SSH protocol and port 22
resource "aws_vpc_security_group_ingress_rule" "bastion-to-mysql" {
  security_group_id            = local.mysql_sg_id
  referenced_security_group_id = local.bastion_sg_id
  from_port                    = 22
  to_port                      = 22
  ip_protocol                  = "tcp"
  description                  = "SSH from Bastion to MySql"

  tags = {
    Name = "bastion-to-mysql"
  }
}

# From bastion to rabbitmq on SSH protocol and port 22
resource "aws_vpc_security_group_ingress_rule" "bastion-to-rabbitmq" {
  security_group_id            = local.rabbitmq_sg_id
  referenced_security_group_id = local.bastion_sg_id
  from_port                    = 22
  to_port                      = 22
  ip_protocol                  = "tcp"
  description                  = "SSH from Bastion to RabbitMQ"

  tags = {
    Name = "bastion-to-rabbitmq"
  }
}

