variable "vpc_cidr" {
    type = string
    default = "10.0.0.0/16"
}

variable "project_name" {
    default = "test"
}

variable "environment" {
    default = "dev"
}

variable "vpc_tags" {
    default = {
        name = "roboshop"
        terraform = true
    }
}

variable "public_subnet_cidrs" {
    default = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnet_cidrs" {
    default = ["10.0.3.0/24", "10.0.4.0/24"]
}

variable "database_subnet_cidrs" {
    default = ["10.0.5.0/24", "10.0.6.0/24"]
}