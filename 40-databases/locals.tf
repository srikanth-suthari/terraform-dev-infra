locals {
    # Retrieving the ami_id using data sources using the owner id and name of the image attributes
    ami_id = data.aws_ami.joindevops.id

    common_name_suffix = "${var.project_name}-${var.environment}" # roboshop-dev
    #Bastion sg is created by the sg module, stored in ssm parameters and we are retrieving it using data sources
    mongodb_sg_id = data.aws_ssm_parameter.mongodb_sg_id.value
    redis_sg_id = data.aws_ssm_parameter.redis_sg_id.value
    mysql_sg_id = data.aws_ssm_parameter.mysql_sg_id.value
    rabbitmq_sg_id = data.aws_ssm_parameter.rabbitmq_sg_id.value
    database_subnet_id = split("," , data.aws_ssm_parameter.database_subnet_ids.value)[0]
    common_tags = {
        Project = var.project_name
        Environment = var.environment
        Terraform = "true"
    }
}