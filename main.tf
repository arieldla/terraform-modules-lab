terraform {
  required_version = ">= 1.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
  backend "s3" {
    bucket       = "dla-tstate"
    key          = "terraform-lab/terraform.tfstate"
    region       = "us-east-1"
    use_lockfile = true
    profile      = "IAMadmin"
  }
}

provider "aws" {
  region  = var.aws_region
  profile = var.aws_profile
}

module "web_sg" {
  source       = "./modules/sg"
  name         = "dla-tf-lab-${terraform.workspace}-sg"
  vpc_id       = var.vpc_id
  ingress_port = 80
  description  = "Web SG - ${terraform.workspace} environment"
}

module "web_server" {
  source        = "./modules/ec2"
  name          = "dla-tf-lab-${terraform.workspace}-web"
  instance_type = var.instance_type
  subnet_id     = var.subnet_id
  sg_id         = module.web_sg.sg_id
  environment   = terraform.workspace
}

# Import target - manually created SG
resource "aws_security_group" "imported" {
  name        = "dla-tf-import-test-sg"
  description = "Manually created SG to be imported"
  vpc_id      = var.vpc_id

  tags = {
    Name          = "dla-tf-import-test-sg"
    ManagedBy     = "terraform"
    ResourceGroup = "Dev"
  }
}

# Add to aws_security_group.imported - paste inside the resource block in VSCode
