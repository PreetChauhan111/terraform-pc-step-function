module "step_functions" {
  source  = "terraform-aws-modules/step-functions/aws"
  version = "5.1.0"

  create     = var.create
  name       = var.name
  type       = var.type
  definition = var.definition
  publish    = var.publish
  tags       = var.tags

  logging_configuration      = var.logging_configuration
  encryption_configuration   = var.encryption_configuration
  sfn_state_machine_timeouts = var.sfn_state_machine_timeouts
  region                     = var.region

  # IAM Role
  create_role                = var.create_role
  use_existing_role          = var.use_existing_role
  role_arn                   = var.role_arn
  role_name                  = var.role_name
  role_description           = var.role_description
  role_path                  = var.role_path
  role_permissions_boundary  = var.role_permissions_boundary
  role_force_detach_policies = var.role_force_detach_policies
  role_tags                  = var.role_tags
  trusted_entities           = var.trusted_entities
  aws_region_assume_role     = var.aws_region_assume_role

  # IAM Policy Attachments
  attach_policies_for_integrations = var.attach_policies_for_integrations
  service_integrations             = var.service_integrations
  attach_policy                    = var.attach_policy
  policy                           = var.policy
  attach_policies                  = var.attach_policies
  policies                         = var.policies
  number_of_policies               = var.number_of_policies
  attach_policy_json               = var.attach_policy_json
  policy_json                      = var.policy_json
  attach_policy_jsons              = var.attach_policy_jsons
  policy_jsons                     = var.policy_jsons
  number_of_policy_jsons           = var.number_of_policy_jsons
  attach_policy_statements         = var.attach_policy_statements
  policy_statements                = var.policy_statements
  policy_path                      = var.policy_path

  # CloudWatch Logs
  attach_cloudwatch_logs_policy          = var.attach_cloudwatch_logs_policy
  use_existing_cloudwatch_log_group      = var.use_existing_cloudwatch_log_group
  cloudwatch_log_group_name              = var.cloudwatch_log_group_name
  cloudwatch_log_group_retention_in_days = var.cloudwatch_log_group_retention_in_days
  cloudwatch_log_group_kms_key_id        = var.cloudwatch_log_group_kms_key_id
  cloudwatch_log_group_tags              = var.cloudwatch_log_group_tags
}
