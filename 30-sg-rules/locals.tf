locals {
    mongodb_sg_id = data.aws_ssm_parameter.mongodb_sg_id.value
    bastion_sg_id = data.aws_ssm_parameter.bastion_sg_id.value
    cart_sg_id = data.aws_ssm_parameter.cart_sg_id.value
    catalogue_sg_id = data.aws_ssm_parameter.catalogue_sg_id.value
}