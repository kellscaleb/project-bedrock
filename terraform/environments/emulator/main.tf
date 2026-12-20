data "aws_caller_identity" "current" {}

module "networking" {
  source = "../../modules/networking"

  project_name = "project-bedrock"
  vpc_cidr     = "10.0.0.0/16"
}

module "ecr" {
  source = "../../modules/ecr"

  project_name = "project-bedrock"
}
