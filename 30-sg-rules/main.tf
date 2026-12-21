# Enabling SSH connectivity to bastion host from the internet ["0.0.0.0/0"]
resource "aws_security_group_rule" "internet-to-bastion" {
    type              = "ingress"
    security_group_id = local.bastion_sg_id
    cidr_blocks = ["0.0.0.0/0"]
    from_port         = 22
    protocol          = "tcp"
    to_port           = 22
    description = "SSH from Internet to Bastion Host"
}

# These are Databases which are used in our RoboShop-Project
# The source will be the bastion sg_id(bastion security group id)
# The mongodb accepts the incoming traffic only from bastion sg_id on SSH protocol and 22 port
# From bastion to mongodb instances on SSH protocol and 22 port
resource "aws_security_group_rule" "bastion-to-mongodb" {
    type = "ingress"
    security_group_id = local.mongodb_sg_id
    source_security_group_id = local.bastion_sg_id
    from_port = 22
    protocol = "tcp"
    to_port = 22
    description = "SSH from Bastion to Mongodb"

}

# From bastion to redis on SSH protocol and 22 port
resource "aws_security_group_rule" "bastion-to-redis" {
    type = "ingress"
    security_group_id = local.redis_sg_id
    source_security_group_id = local.bastion_sg_id
    from_port = 22
    protocol = "-1"
    to_port = 22
    description = "SSH from Bastion to Redis"
}

# From bastion to mysql on SSH protocol and 22 port
resource "aws_security_group_rule" "bastion-to-mysql" {
    type = "ingress"
    security_group_id = local.mysql_sg_id
    source_security_group_id = local.bastion_sg_id
    from_port = 22
    protocol = "-1"
    to_port = 22
    description = "SSH from Bastion to MySql"
}

# From bastion to rabbitmq on SSH protocol and 22 port
resource "aws_security_group_rule" "bastion-to-rabbitmq" {
    type = "ingress"
    security_group_id = local.rabbitmq_sg_id
    source_security_group_id = local.bastion_sg_id
    from_port = 22
    protocol = "-1"
    to_port = 22
    description = "SSH from Bastion to RabbitMQ"
}

# From bastion to catalogue on SSH protocol and 22 port
resource "aws_security_group_rule" "bastion-to-catalogue" {
    type = "ingress"
    security_group_id = local.catalogue_sg_id
    source_security_group_id = local.bastion_sg_id
    from_port = 22
    protocol = "-1"
    to_port = 22
    description = "SSH from Bastion to Catalogue"
}

# From bastion to user on SSH protocol and 22 port
resource "aws_security_group_rule" "bastion-to-user" {
    type = "ingress"
    security_group_id = local.user_sg_id
    source_security_group_id = local.bastion_sg_id
    from_port = 22
    protocol = "-1"
    to_port = 22
    description = "SSH from Bastion to User"
}

# From bastion to cart on SSH protocol and 22 port
resource "aws_security_group_rule" "bastion-to-cart" {
    type = "ingress"
    security_group_id = local.cart_sg_id
    source_security_group_id = local.bastion_sg_id
    from_port = 22
    protocol = "-1"
    to_port = 22
    description = "SSH from Bastion to Cart"
}

# From bastion to shipping on SSH protocol and 22 port
resource "aws_security_group_rule" "bastion-to-shipping" {
    type = "ingress"
    security_group_id = local.shipping_sg_id
    source_security_group_id = local.bastion_sg_id
    from_port = 22
    protocol = "-1"
    to_port = 22
    description = "SSH from Bastion to Shipping"
}

# From bastion to payment on SSH protocol and 22 port
resource "aws_security_group_rule" "bastion-to-payment" {
    type = "ingress"
    security_group_id = local.payment_sg_id
    source_security_group_id = local.bastion_sg_id
    from_port = 22
    protocol = "-1"
    to_port = 22
    description = "SSH from Bastion to Payment"
}

# From bastion to dispatch on SSH protocol and 22 port
resource "aws_security_group_rule" "dispatch-to-frontend" {
    type = "ingress"
    security_group_id = local.dispatch_sg_id
    source_security_group_id = local.bastion_sg_id
    from_port = 22
    protocol = "-1"
    to_port = 22
    description = "SSH from Bastion to Dispatch"
}

# Frontend Service
# From bastion to frontend on SSH protocol and 22 port
resource "aws_security_group_rule" "bastion-to-frontend" {
    type = "ingress"
    security_group_id = local.frontend_sg_id
    source_security_group_id = local.bastion_sg_id
    from_port = 22
    protocol = "-1"
    to_port = 22
    description = "SSH from Bastion to Frontend"
}