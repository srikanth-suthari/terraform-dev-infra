variable "project_name" {
    default = "roboshop"
}

variable "environment" {
    default = "dev"
}

variable "mysql_password" {
  type      = string
  sensitive = true
  default = "RoboShop@1"
}