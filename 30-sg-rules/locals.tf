locals {
    mongodb_sg_id = data.aws_ssm_parameters.mongodb_sg_id
    bastion_sg_id = data.aws_ssm_parameters.bastion_sg_id
}