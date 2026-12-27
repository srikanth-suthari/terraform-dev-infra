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
# The mongodb accepts the incoming traffic only from bastion host on SSH protocol and port 22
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
# From catalogue to mongodb on mongodb's default protocol and default port - 27017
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

# From user to mongodb on mongodb's default protocol and default port - 27017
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

# From user to redis on redis's default protocol and default port - 6379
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

# From cart to redis on redis's default protocol and default port - 6379
resource "aws_vpc_security_group_ingress_rule" "cart-to-redis" {
  security_group_id            = local.redis_sg_id
  referenced_security_group_id = local.cart_sg_id
  from_port                    = 6379
  to_port                      = 6379
  ip_protocol                  = "tcp"
  description                  = "Redis is accepting requests from Cart service on port 6379"

  tags = {
    Name = "cart-to-redis"
  }
}

# From shipping to mysql on mysql's default protocol and default port - 3306
resource "aws_vpc_security_group_ingress_rule" "shipping-to-mysql" {
  security_group_id            = local.mysql_sg_id
  referenced_security_group_id = local.shipping_sg_id
  from_port                    = 3306
  to_port                      = 3306
  ip_protocol                  = "tcp"
  description                  = "MySql is accepting requests from Shipping service on port 3306"

  tags = {
    Name = "shipping-to-mysql"
  }
}

# From payment to rabbitmq on rabbitmq's default protocol and default port - 3306
resource "aws_vpc_security_group_ingress_rule" "payment-to-rabbitmq" {
  security_group_id            = local.rabbitmq_sg_id
  referenced_security_group_id = local.payment_sg_id
  from_port                    = 5672
  to_port                      = 5672
  ip_protocol                  = "tcp"
  description                  = "RabbitMQ is accepting requests from Payment service on port 3306"

  tags = {
    Name = "payment-to-rabbitmq"
  }
}

# From rabbitmq to dispatch on dispatch's default protocol and default port - 8080
resource "aws_vpc_security_group_ingress_rule" "rabbitmq-to-dispatch" {
  security_group_id            = local.dispatch_sg_id
  referenced_security_group_id = local.rabbitmq_sg_id
  from_port                    = 8080
  to_port                      = 8080
  ip_protocol                  = "tcp"
  description                  = "Dispatch is accepting requests from RabbitMQ service on port 8080"

  tags = {
    Name = "rabbitmq-to-dispatch"
  }
}

# The communication between internal backend services e.g: cart to catalogue through the backend_alb
# All the requests pass through the backend_alb to maintain the High Availability of our application
# From bastion to backend_alb on tcp protocol and port-80 - backend_alb is accepting traffic on port 80
# backend_alb is accepting traffic from bastion on tcp protocol and port 80 - * from bastion
resource "aws_vpc_security_group_ingress_rule" "bastion-to-backend_alb" {
  security_group_id            = local.backend_alb_sg_id
  referenced_security_group_id = local.bastion_sg_id
  from_port                    = 80
  to_port                      = 80
  ip_protocol                  = "tcp"
  description                  = "Backend ALB is accepting traffic from bastion host on port 80 - just to test if the backend alb is accepting the traffic on port 80"

  tags = {
    Name = "bastion-to-backend-alb"
  }
}

# Catalogue is accepting traffic from backend_alb on tcp protocol and port 80 - * from backend_alb
resource "aws_vpc_security_group_ingress_rule" "backend_alb-to-catalogue" {
  security_group_id            = local.catalogue_sg_id
  referenced_security_group_id = local.backend_alb_sg_id
  from_port                    = 80
  to_port                      = 80
  ip_protocol                  = "tcp"
  description                  = "Catalogue is accepting requests from Backend-ALB on port 80"

  tags = {
    Name = "backend_alb-to-catalogue"
  }
}

# User is accepting traffic from backend_alb on tcp protocol and port 80 - * from backend_alb
resource "aws_vpc_security_group_ingress_rule" "backend_alb-to-user" {
  security_group_id            = local.user_sg_id
  referenced_security_group_id = local.backend_alb_sg_id
  from_port                    = 80
  to_port                      = 80
  ip_protocol                  = "tcp"
  description                  = "User is accepting requests from Backend-ALB on port 80"

  tags = {
    Name = "backend_alb-to-user"
  }
}

# Cart is accepting traffic from backend_alb on tcp protocol and port 80 - * from backend_alb
resource "aws_vpc_security_group_ingress_rule" "backend_alb-to-cart" {
  security_group_id            = local.cart_sg_id
  referenced_security_group_id = local.backend_alb_sg_id
  from_port                    = 80
  to_port                      = 80
  ip_protocol                  = "tcp"
  description                  = "Cart is accepting requests from Backend-ALB on port 80"

  tags = {
    Name = "backend_alb-to-cart"
  }
}

# Shipping is accepting traffic from backend_alb on tcp protocol and port 80 - * from backend_alb
resource "aws_vpc_security_group_ingress_rule" "backend_alb-to-shipping" {
  security_group_id            = local.shipping_sg_id
  referenced_security_group_id = local.backend_alb_sg_id
  from_port                    = 80
  to_port                      = 80
  ip_protocol                  = "tcp"
  description                  = "Shipping is accepting requests from Backend-ALB on port 80"

  tags = {
    Name = "backend_alb-to-shipping"
  }
}

# Payment is accepting traffic from backend_alb on tcp protocol and port 80 - * from backend_alb
resource "aws_vpc_security_group_ingress_rule" "backend_alb-to-payment" {
  security_group_id            = local.payment_sg_id
  referenced_security_group_id = local.backend_alb_sg_id
  from_port                    = 80
  to_port                      = 80
  ip_protocol                  = "tcp"
  description                  = "Payment is accepting requests from Backend-ALB on port 80"

  tags = {
    Name = "backend_alb-to-payment"
  }
}