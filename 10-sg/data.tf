data "aws_ssm_parameter" "vpc_id" {
  name = "/${var.project_name}/${var.environment}/vpc_id"
}

# we need to create this and use this parameters from bastion
# data "aws_ssm_parameter" "bastion_sg_id" {
#   name = "/${var.project_name}/${var.environment}/bastion_sg_id"
# }