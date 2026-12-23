output "id" {
  value       = aws_ecs_cluster.this.id
  description = "ECS Cluster ID"
}

output "name" {
  value       = aws_ecs_cluster.this.name
  description = "ECS Cluster name"
}

output "arn" {
  value       = aws_ecs_cluster.this.arn
  description = "ECS Cluster ARN"
}

output "kms_key_arn" {
  value       = try(aws_kms_key.this[0].arn, null)
  description = "KMS Key ARN used for ECS Exec encryption, or null if create_kms_key is false"
}

output "log_group_name" {
  value       = aws_cloudwatch_log_group.this.name
  description = "CloudWatch Log Group name for ECS Exec logs"
}
