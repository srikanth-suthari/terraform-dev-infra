# Enabling SSH connectivity to each instance of each subnet like public, private and database from bastion.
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

# Backend Services
# From bastion to catalogue on SSH protocol and port 22
resource "aws_vpc_security_group_ingress_rule" "bastion-to-catalogue" {
  security_group_id            = local.catalogue_sg_id
  referenced_security_group_id = local.bastion_sg_id
  from_port                    = 22
  to_port                      = 22
  ip_protocol                  = "tcp"
  description                  = "SSH from Bastion to Catalogue"

  tags = {
    Name = "bastion-to-catalogue"
  }
}

# From bastion to user on SSH protocol and port 22
resource "aws_vpc_security_group_ingress_rule" "bastion-to-user" {
  security_group_id            = local.user_sg_id
  referenced_security_group_id = local.bastion_sg_id
  from_port                    = 22
  to_port                      = 22
  ip_protocol                  = "tcp"
  description                  = "SSH from Bastion to User"

  tags = {
    Name = "bastion-to-user"
  }
}

# From bastion to cart on SSH protocol and port 22
resource "aws_vpc_security_group_ingress_rule" "bastion-to-cart" {
  security_group_id            = local.cart_sg_id
  referenced_security_group_id = local.bastion_sg_id
  from_port                    = 22
  to_port                      = 22
  ip_protocol                  = "tcp"
  description                  = "SSH from Bastion to Cart"

  tags = {
    Name = "bastion-to-cart"
  }
}

# From bastion to shipping on SSH protocol and port 22
resource "aws_vpc_security_group_ingress_rule" "bastion-to-shipping" {
  security_group_id            = local.shipping_sg_id
  referenced_security_group_id = local.bastion_sg_id
  from_port                    = 22
  to_port                      = 22
  ip_protocol                  = "tcp"
  description                  = "SSH from Bastion to Shipping"

  tags = {
    Name = "bastion-to-shipping"
  }
}

# From bastion to payment on SSH protocol and port 22
resource "aws_vpc_security_group_ingress_rule" "bastion-to-payment" {
  security_group_id            = local.payment_sg_id
  referenced_security_group_id = local.bastion_sg_id
  from_port                    = 22
  to_port                      = 22
  ip_protocol                  = "tcp"
  description                  = "SSH from Bastion to Payment"

  tags = {
    Name = "bastion-to-payment"
  }
}

# From bastion to dispatch on SSH protocol and port 22
resource "aws_vpc_security_group_ingress_rule" "bastion-to-dispatch" {
  security_group_id            = local.dispatch_sg_id
  referenced_security_group_id = local.bastion_sg_id
  from_port                    = 22
  to_port                      = 22
  ip_protocol                  = "tcp"
  description                  = "SSH from Bastion to Dispatch"

  tags = {
    Name = "bastion-to-dispatch"
  }
}

# Frontend Service
# From bastion to frontend on SSH protocol and port 22
resource "aws_vpc_security_group_ingress_rule" "bastion-to-frontend" {
  security_group_id            = local.frontend_sg_id
  referenced_security_group_id = local.bastion_sg_id
  from_port                    = 22
  to_port                      = 22
  ip_protocol                  = "tcp"
  description                  = "SSH from Bastion to Frontend"

  tags = {
    Name = "bastion-to-frontend"
  }
}

# Enabling connectivity between backend services and database services
# From catalogue to mongodb on mongodb's default protocol and default port-27017
resource "aws_vpc_security_group_ingress_rule" "catalogue-to-mongodb" {
  security_group_id            = local.mongodb_sg_id
  referenced_security_group_id = local.catalogue_sg_id
  from_port                    = 27017
  to_port                      = 27017
  ip_protocol                  = "tcp"
  description                  = "Catalogue is accessing products list from MongoDB on port 27017"

  tags = {
    Name = "catalogut-to-mongodb"
  }
}

# From user to mongodb on mongodb's default protocol and default port-27017
resource "aws_vpc_security_group_ingress_rule" "user-to-mongodb" {
  security_group_id            = local.mongodb_sg_id
  referenced_security_group_id = local.user_sg_id
  from_port                    = 27017
  to_port                      = 27017
  ip_protocol                  = "tcp"
  description                  = "MongoDB is accepting requests from User service on port 27017"

  tags = {
    Name = "user-to-mongodb"
  }
}

# From user to redis on redis's default protocol and default port-6379
resource "aws_vpc_security_group_ingress_rule" "user-to-redis" {
  security_group_id            = local.redis_sg_id
  referenced_security_group_id = local.user_sg_id
  from_port                    = 6379
  to_port                      = 6379
  ip_protocol                  = "tcp"
  description                  = "Redis is accepting requests from User service on port 6379"

  tags = {
    Name = "user-to-redis"
  }
}