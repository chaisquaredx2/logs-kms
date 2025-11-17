variable "default_region" {
  description = "Primary AWS region that Terraform will use for commands that are not region specific."
  type        = string
  default     = "us-east-1"
}

variable "alias_prefix" {
  description = "Prefix used for the AWS KMS aliases that are created per region."
  type        = string
  default     = "logs/kms"
}

variable "key_admin_arns" {
  description = "Additional IAM principals that should receive full administrator permissions to every key."
  type        = list(string)
  default     = []
}

variable "enable_key_rotation" {
  description = "Turn on automatic annual key rotation for every regional CMK."
  type        = bool
  default     = true
}

variable "account_region_configs" {
  description = <<-EOT
  Map keyed by an arbitrary account label (e.g., "prod" or "sandbox"). Each entry
  specifies a map of regions to configure. Each region includes the provider alias
  that Terraform should use, which lets you target one or many regions per account
  without editing the main module.
  EOT
  type = map(object({
    default_cloudwatch_logs_account_id = optional(string)
    regions = map(object({
      provider_alias             = string
      key_description            = optional(string)
      deletion_window_in_days    = optional(number)
      cloudwatch_logs_account_id = optional(string)
    }))
  }))

  default = {
    primary = {
      default_cloudwatch_logs_account_id = "031047417365"
      regions = {
        "us-east-1" = {
          provider_alias = "use1"
        }
        "us-west-2" = {
          provider_alias = "usw2"
        }
      }
    }
  }
}
