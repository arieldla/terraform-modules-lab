variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "aws_profile" {
  type    = string
  default = "IAMadmin"
}

variable "vpc_id" {
  type    = string
  default = "vpc-068791b0905b857bb"
}

variable "subnet_id" {
  type    = string
  default = "subnet-0a78dad564a8ef907"
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "environment" {
  type    = string
  default = "lab"
}
