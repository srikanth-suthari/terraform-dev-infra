resource "aws_instance" "bastion" {
    ami = local.ami_id
    instance_type = "t3.micro"
    subnet_id = local.public_subnet_id
    vpc_security_group_ids = [local.bastion_sg_id]
    tags = merge (
        local.common_tags,
        {
            Name = "${var.project_name}-${var.environment}-bastion"
        }
    )
}

# 1. Create the IAM Role with an EC2 Trust Policy
resource "aws_iam_role" "bastion_administrator" {
  name = "EC2AdministratorRoleBastion"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect    = "Allow"
        Action    = "sts:AssumeRole"
        Principal = { Service = "https://amazonaws.com" }
      }
    ]
  })
}

# 2. Attach the AWS-Managed AdministratorAccess Policy
resource "aws_iam_role_policy_attachment" "bastion_admin_role_n_policy" {
  role       = aws_iam_role.bastion_admin_role_n_policy.name
  policy_arn = "arn:aws:iam::aws:policy/AdministratorAccess"
}

# 3. Create an Instance Profile (required if attaching to an EC2 instance)
resource "aws_iam_instance_profile" "bastion_instance_profile" {
  name = "EC2AdministratorInstanceProfile"
  role = aws_iam_role.bastion_administrator.name
}
