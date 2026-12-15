variable "vpc_cidr" {
    default = ["10.0.0.0/16"]
}

variable "project_name" {
    default = "test"
}

variable "environment" {
    default = "dev"
}

variable "public_subnet_cidrs" {
    default = ["10.0.1.0/24", "10.0.2.0/24"]
}

