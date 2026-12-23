provider "aws" {
  region = "eu-west-1"
}

module "ecs_cluster" {
  source = "../../"

  name = "example-minimal"
}
