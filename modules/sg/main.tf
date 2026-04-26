variable "name" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "ingress_port" {
  type = number
}

variable "description" {
  type    = string
  default = "Managed by Terraform"
}

resource "aws_security_group" "this" {
  name        = var.name
  description = var.description
  vpc_id      = var.vpc_id

  ingress {
    from_port   = var.ingress_port
    to_port     = var.ingress_port
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name          = var.name
    ManagedBy     = "terraform"
    ResourceGroup = "Dev"
  }
}

output "sg_id" {
  value = aws_security_group.this.id
}
