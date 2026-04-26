# terraform-modules-lab

DLAGROUP CloudSkills - Day 19 Terraform Lab

## What is covered
- Reusable EC2 + Security Group modules
- S3 remote backend with use_lockfile
- terraform_remote_state data source
- Workspaces dev/prod environments
- terraform import for existing resources

## Structure
terraform-lab/
  main.tf
  variables.tf
  outputs.tf
  modules/
    ec2/main.tf
    sg/main.tf

## Backend
S3 bucket: dla-tstate
Key: terraform-lab/terraform.tfstate
