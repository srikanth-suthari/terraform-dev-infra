output "mongodb_private_ip" {
    value = aws_instance.mongodb.private_ip
}

output "redis_private_ip" {
    value = aws_instance.redis.private_ip
}

output "rabbitmq_private_ip" {
    value = aws_instance.rabbitmq.private_ip
}

# output "redis_private_ip" {
#     value = aws_instance.redis.private_ip
# }

# output "mysql_private_ip" {
#     value = aws_instance.mysql.private_ip
# }

# output "rabbitmq_private_ip" {
#     value = aws_instance.rabbitmq.private_ip
# }