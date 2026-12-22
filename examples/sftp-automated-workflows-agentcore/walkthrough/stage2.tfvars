################################################################################
# Stage 2: Add Malware Protection
# Components: Stage 0 + Stage 1 + GuardDuty Malware Protection
#
# This stage adds automated malware scanning:
# - GuardDuty Malware Protection for uploaded files
# - Automatic routing to clean/quarantine/error buckets
# - SNS notifications for detected threats
################################################################################

################################################################################
# Stage 0-2 Components (Enable)
################################################################################

enable_identity_center         = true # IAM Identity Center for internal user management
enable_cognito                 = true # Cognito User Pool for external authentication
enable_agentcore_agents        = true # AgentCore agent runtimes (from stage 0)
enable_agentcore_observability = true # CloudWatch Transaction Search + agent log/trace delivery
enable_custom_idp              = true # Custom Lambda IDP for Transfer Family
enable_transfer_server         = true # SFTP server for file uploads
enable_malware_protection      = true # GuardDuty malware scanning and routing

################################################################################
# Future Stages (Disabled)
################################################################################

enable_agentcore = false # Stage 3: AI claims orchestration (gateway + orchestrator)
enable_webapp    = false # Stage 4: Web app for internal users

################################################################################
# Cognito Configuration
################################################################################

cognito_username      = "anycompany-repairs"             # External user username
cognito_user_email    = "repairs@anycompany.example.com" # External user email
cognito_domain_prefix = "anycompany-insurance"           # Cognito hosted UI domain prefix

################################################################################
# Resource Tags
################################################################################

tags = {
  Environment  = "Dev"
  DeployedFrom = "terraform-aws-transfer-family"
  ExampleName  = "sftp-automated-workflows-agentcore"
}
