locals {
  log_group_name = "/ecs/${local.cluster_name}"

  # Built from the name because the key policy needs it before the log group exists.
  log_group_arn = "arn:${data.aws_partition.current.partition}:logs:${data.aws_region.current.region}:${data.aws_caller_identity.current.account_id}:log-group:${local.log_group_name}"

  cluster_name = var.name == null ? "sudo-${random_string.this[0].result}" : var.name
}

resource "random_string" "this" {
  count   = var.name == null ? 1 : 0
  length  = 8
  special = false
  upper   = false
}
