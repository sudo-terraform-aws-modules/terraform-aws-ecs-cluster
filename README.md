<!-- prettier-ignore-start -->
# terraform-aws-ecs-cluster

| [![Terraform CI](https://github.com/sudo-terraform-aws-modules/terraform-aws-ecs-cluster/actions/workflows/main.yml/badge.svg)](https://github.com/sudo-terraform-aws-modules/terraform-aws-ecs-cluster/actions/workflows/main.yml) | [![Terraform](https://img.shields.io/badge/terraform-%3E%3D1.3.0-7B42BC?logo=terraform)](versions.tf) | [![AWS provider](https://img.shields.io/badge/aws%20provider-%3E%3D6.0.0-FF9900)](versions.tf) | [![License](https://img.shields.io/github/license/sudo-terraform-aws-modules/terraform-aws-ecs-cluster)](LICENSE) |
| --- | --- | --- | --- |

<img width="600" alt="SUDO x AWS" src="https://github.com/user-attachments/assets/f7044ff9-afce-4811-91c6-2f3c95635abb" />

Creates an AWS ECS Cluster with optional KMS encryption for ECS Exec, CloudWatch logging, and Container Insights.

## Usage

### Basic Cluster

```hcl
module "ecs_cluster" {
  source  = "sudo-terraform-aws-modules/ecs-cluster/aws"
  version = "2.0.0"

  name               = "my-cluster"
  container_insights = true
}
```

### Cluster with KMS Encryption for ECS Exec

```hcl
module "ecs_cluster" {
  source  = "sudo-terraform-aws-modules/ecs-cluster/aws"
  version = "2.0.0"

  name                    = "my-cluster"
  container_insights      = true
  create_kms_key          = true
  kms_key_deletion_window = 14
  log_retention_days      = 30

  tags = { Environment = "prod" }
}
```

### Cluster without KMS (no ECS Exec encryption)

```hcl
module "ecs_cluster" {
  source  = "sudo-terraform-aws-modules/ecs-cluster/aws"
  version = "2.0.0"

  name           = "my-cluster"
  create_kms_key = false
}
```

See [examples/minimal](examples/minimal) and [examples/complete](examples/complete).

## Things to know before you apply

**Upgrading from 1.x replaces the log group.** The ECS Exec log group is now named `/ecs/<cluster name>`. Export any logs you need to keep before applying. The cluster and KMS key are kept.

**`create_kms_key = false`** removes the ECS Exec configuration from the cluster along with the key.

<!-- prettier-ignore-end -->

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.3.0 |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | >= 6.0.0 |
| <a name="requirement_random"></a> [random](#requirement\_random) | >= 3.1.0 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_aws"></a> [aws](#provider\_aws) | >= 6.0.0 |
| <a name="provider_random"></a> [random](#provider\_random) | >= 3.1.0 |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [aws_cloudwatch_log_group.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/cloudwatch_log_group) | resource |
| [aws_ecs_cluster.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/ecs_cluster) | resource |
| [aws_kms_alias.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/kms_alias) | resource |
| [aws_kms_key.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/kms_key) | resource |
| [random_string.this](https://registry.terraform.io/providers/hashicorp/random/latest/docs/resources/string) | resource |
| [aws_caller_identity.current](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/caller_identity) | data source |
| [aws_partition.current](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/partition) | data source |
| [aws_region.current](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/region) | data source |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_container_insights"></a> [container\_insights](#input\_container\_insights) | (optional) Enable Container Insights. Default: true | `bool` | `true` | no |
| <a name="input_create_kms_key"></a> [create\_kms\_key](#input\_create\_kms\_key) | (optional) Create a KMS key for ECS Exec encryption. When false, ECS Exec logging runs without encryption. Default: true | `bool` | `true` | no |
| <a name="input_kms_key_deletion_window"></a> [kms\_key\_deletion\_window](#input\_kms\_key\_deletion\_window) | (optional) KMS key deletion window in days. Default: 7 | `number` | `7` | no |
| <a name="input_log_retention_days"></a> [log\_retention\_days](#input\_log\_retention\_days) | (optional) CloudWatch log retention in days. Default: 90 | `number` | `90` | no |
| <a name="input_name"></a> [name](#input\_name) | (optional) Cluster name. Default: randomly generated | `string` | `null` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | (optional) Tags to apply to all resources. | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_arn"></a> [arn](#output\_arn) | ECS Cluster ARN |
| <a name="output_id"></a> [id](#output\_id) | ECS Cluster ID |
| <a name="output_kms_key_arn"></a> [kms\_key\_arn](#output\_kms\_key\_arn) | KMS Key ARN used for ECS Exec encryption, or null if create\_kms\_key is false |
| <a name="output_log_group_name"></a> [log\_group\_name](#output\_log\_group\_name) | CloudWatch Log Group name for ECS Exec logs |
| <a name="output_name"></a> [name](#output\_name) | ECS Cluster name |
<!-- END_TF_DOCS -->
