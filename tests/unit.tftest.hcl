# Unit tests run against mock providers, so they need no AWS credentials.

mock_provider "aws" {}
mock_provider "random" {}

variables {
  name = "unit-test"
}

run "secure_defaults" {
  command = plan

  assert {
    condition     = aws_kms_key.this[0].enable_key_rotation
    error_message = "KMS key rotation must be on by default."
  }

  assert {
    condition     = aws_cloudwatch_log_group.this.name == "/ecs/unit-test" && aws_cloudwatch_log_group.this.retention_in_days == 90
    error_message = "The log group must be /ecs/<name> with 90 days of retention."
  }

  assert {
    condition     = one(aws_ecs_cluster.this.setting).value == "enabled"
    error_message = "Container Insights must be on by default."
  }
}

run "without_kms_key" {
  command = plan

  variables {
    create_kms_key = false
  }

  assert {
    condition     = length(aws_kms_key.this) == 0 && length(aws_ecs_cluster.this.configuration) == 0 && output.kms_key_arn == null
    error_message = "Disabling the key must remove the key and the ECS Exec configuration."
  }
}

run "rejects_short_deletion_window" {
  command = plan

  variables {
    kms_key_deletion_window = 3
  }

  expect_failures = [var.kms_key_deletion_window]
}
