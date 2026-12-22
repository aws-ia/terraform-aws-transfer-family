# Changelog

All notable changes to this module are documented here. Entries before v0.8.0 are summarised
from the GitHub releases.

## [Unreleased]

## [v0.8.0]

### Added

- ABP v2 repository layout: template CI and publication workflows, `.github/CODEOWNERS`,
  `AUTHOR_GUIDE.md`, `Makefile`, `.template-version` and `CHANGELOG.md`.
- `providers.tf` with the module user agent in `provider_meta "aws"`.
- `make sync-transfer-server`, and a Static Tests check that `modules/transfer-server` matches
  the root module.

### Changed

- Replaced the ABP v1 automation (`.project_automation/`, `.project_config.yml`,
  `.copier-answers.yml`, tfsec config, root `CODEOWNERS`) with the template's v2 equivalents.
- Updated `.config/.tflint.hcl` to the template's version (AWS ruleset 0.47.0).
- Applied `terraform fmt -recursive` (formatting only).

### Removed

- The `version-bump` workflow: releases bump `VERSION` and `CHANGELOG.md` in the
  `develop` → `main` PR, and Publication tags from `VERSION`.
- The `sync-transfer-server-module` workflow, replaced by `make sync-transfer-server` and the
  Static Tests check above.

### Fixed

## [v0.7.5]

### Added

- `terraform.tfvars.example` for the Entra ID example.

### Fixed

- Allow `TransferSecurityPolicy-AS2Restricted-2025-07` as a security policy.

## [v0.7.4]

### Added

- Okta example supports multiple SFTP users via `okta_users`.

### Fixed

- Custom IdP: restore the API Gateway `urlDecode` and base64 password handling.
- Pin `mcp` to `>=1.11.0,<2.0.0` in the AgentCore agents.

## [v0.7.3]

### Fixed

- Prevent script injection in the sync-transfer-server-module workflow.
- Longer `random_pet` names in tests to reduce collisions.

## [v0.7.2]

### Added

- Login banners on the Transfer server.

## [v0.7.1]

### Added

- Configurable `s3_storage_options`.

## [v0.7.0]

### Added

- `sftp-automated-workflows-agentcore` example (AI claims processing).

### Changed

- Examples reorganised for registry use; provider versions locked and modules referenced by relative path.

## [v0.6.0]

### Added

- Okta and Entra ID custom IdP examples.

### Fixed

- Random suffix on the signer signing profile name; API Gateway integration and server permissions.

## [v0.5.1]

### Fixed

- Invalid S3 IAM action (`s3:ListBuckets` to `s3:ListBucket`) in the transfer-web-app module.

## [v0.5.0]

### Added

- Transfer Family web app module and example.

## [v0.4.4]

### Added

- API Gateway integration in the custom IdP examples.

## [v0.4.3]

### Changed

- transfer-custom-idp-solution updates and deletion-protection setting.

## [v0.4.2]

### Fixed

- Malware protection fixes.

## [v0.4.1]

### Added

- Cognito custom IdP example.

## [v0.4.0]

### Added

- Identity provider support in the server module; custom IdP solution module.

## [v0.3.1]

### Changed

- Scoped down GitHub token permissions in CI.

## [v0.3.0]

### Added

- Malware protection with GuardDuty.

## [v0.2.7]

### Added

- Multiple SSH keys per Transfer Family user.

## [v0.2.6]

### Changed

- transfer-server submodule synced from the root module; automated version bump.

## [v0.2.5]

### Fixed

- Connector module documentation.

## [v0.2.4]

### Fixed

- Architecture diagram and README.

## [v0.2.3]

### Fixed

- Connector module README.

## [v0.2.2]

### Changed

- IAM role creation extracted from the SFTP connector module; `kms_key_arn` standardised.

## [v0.2.1]

### Fixed

- End-to-end tests for the connector module.

## [v0.2.0]

### Added

- SFTP connector module.

## [v0.1.5]

### Changed

- Permissions aligned with the documentation.

## [v0.1.4]

### Fixed

- Version upgrades and added security checks.

## [v0.1.3]

### Changed

- `users_file` is optional for bulk import.

## [v0.1.2]

### Fixed

- Documentation fixes.

## [v0.1.1]

### Fixed

- Documentation fixes.

## [v0.1.0]

### Added

- VPC `endpoint_type` and `endpoint_details` support.

## [v0.0.6]

### Added

- `workflow_details` on the Transfer server.

## [v0.0.5]

### Added

- 2025 Transfer security policies (including FIPS) and `ssh-ed25519` keys.

## [v0.0.4]

### Fixed

- README typos.

## [v0.0.3]

### Fixed

- Module path in the README.

## [v0.0.2]

### Added

- Initial release of the AWS Transfer server module.
