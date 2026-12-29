# 1. Creating the IAM Role with Trust Policy {as AdministratorRoleBastion}
resource "aws_iam_role" "bastion_administrator" {
  name = "AdministratorRoleBastion"

  # The Administrator Policy is managed by AWS. so, we don't need to create policy seperately and attach it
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

# 2. Attaching the AWS-Managed AdministratorAccess Policy
resource "aws_iam_role_policy_attachment" "bastion_admin_role_n_policy" {
  role       = aws_iam_role.bastion_administrator.name
  policy_arn = "arn:aws:iam::aws:policy/AdministratorAccess"
}

# 3. Creating an Instance Profile (required if attaching to an EC2 instance)
resource "aws_iam_instance_profile" "bastion_instance_profile" {
  name = "AdministratorInstanceProfileBastion"
  role = aws_iam_role.bastion_administrator.name
}
