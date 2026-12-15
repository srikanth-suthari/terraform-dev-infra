# Security Group
resource "aws_security_group" "test" {
    name = "test-instance"
    description = "this is created for testing purpose"
    vpc_id = module.vpc.vpc_id
}