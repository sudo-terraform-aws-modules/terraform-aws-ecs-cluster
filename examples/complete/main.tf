provider "aws" {
  region = "eu-west-1"
}

module "ecs_cluster" {
  source = "../../"

  name                    = "example-complete"
  container_insights      = true
  create_kms_key          = true
  kms_key_deletion_window = 30
  log_retention_days      = 365

  tags = {
    Environment = "STG"
  }
}
