locals {
  cluster_name = var.name == null ? "sudo-${random_string.this[0].result}" : var.name
}

resource "random_string" "this" {
  count   = var.name == null ? 1 : 0
  length  = 8
  special = false
  upper   = false
}
