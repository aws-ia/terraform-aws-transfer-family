# Module telemetry for ABP v2: tags the AWS provider's API calls with this module and version.
# required_version and required_providers stay in versions.tf.
terraform {
  provider_meta "aws" {
    user_agent = ["AWS/1.0 aws-ia/transfer-family:0.8.0"]
  }
}
