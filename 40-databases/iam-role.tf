# Creating SSM Parameter for storing the mysql password
resource "aws_ssm_parameter" "mysql_password" {
  name        = "/roboshop/dev/mysql/mysql_root_password"
  description = "MySQL database password"
  type        = "String"
  value       = var.mysql_password
}

# This role is being created for fetching the mysql password from ssm parameter store
# 1. Define the IAM Role and its Trust Policy
resource "aws_iam_role" "mysql_role" {
  name = "MySqlSSMParameterReader"
  assume_role_policy = jsonencode({
    Version   = "2012-10-17"
    Statement = [{ Action = "sts:AssumeRole", Effect = "Allow", Principal = { Service = "ec2.amazonaws.com" } }]
  })
}

# Here we are creating a custom policy and attaching to the role which we have created
# 2. Define the Customer-Managed IAM Policy for storing MySql password in SSM Parameter
resource "aws_iam_policy" "mysql_policy" {
  name = "MySqlSSMParameterReader"
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "ssm:GetParameter",
          "ssm:GetParameters",
          "ssm:GetParametersByPath"
        ]
        # Replace <region>, <account-id>, and <path> with your values (or use "*" for all parameters)
        Resource = "arn:aws:ssm:us-east-1:831044922599:parameter/roboshop/dev/mysql/mysql_root_password"
      }
    ]
  })
}

# 3. Attaching the Policy to the Role [mysql_policy to mysql_role]
resource "aws_iam_role_policy_attachment" "attach_mysql_role_to_policy" {
  role       = aws_iam_role.mysql_role.name
  policy_arn = aws_iam_policy.mysql_policy.arn
}

# Creating iam instance profile for mysql to attach it to the mysql instance
resource "aws_iam_instance_profile" "mysql_profile" {
  name = "roboshop-dev-mysql"
  role = aws_iam_role.mysql_role.name
}