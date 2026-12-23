# Changelog

All notable changes to this module are documented here. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and the module uses [Semantic Versioning](https://semver.org/).

## [Unreleased]

## [2.0.0] - 2026-12-23

### Added

- `create_kms_key`, `kms_key_deletion_window`, `log_retention_days` and `tags` variables
- KMS key alias and key rotation
- Log group encryption with the module KMS key
- `id`, `kms_key_arn` and `log_group_name` outputs
- Examples, unit tests and CI from the SUDO module template

### Changed

- **Breaking:** the log group is renamed to `/ecs/<cluster name>`, which replaces the existing one
- **Breaking:** requires Terraform >= 1.3.0 and AWS provider >= 6.0.0
- Log retention defaults to 90 days
- Resources are renamed to `this`, with `moved` blocks to preserve state

[Unreleased]: https://github.com/sudo-terraform-aws-modules/terraform-aws-ecs-cluster/compare/v2.0.0...HEAD
[2.0.0]: https://github.com/sudo-terraform-aws-modules/terraform-aws-ecs-cluster/releases/tag/v2.0.0
