variable "region_name" {
  description = "AWS region that the provider alias for this module is targeting."
  type        = string
}

variable "key_alias" {
  description = "Complete alias name (must start with alias/) to attach to the CMK."
  type        = string
}

variable "key_description" {
  description = "Human-friendly description for the CMK."
  type        = string
}

variable "deletion_window_in_days" {
  description = "Waiting period before KMS schedules deletion of the CMK."
  type        = number
}

variable "enable_key_rotation" {
  description = "Enable annual rotation for the CMK."
  type        = bool
}

variable "key_admin_arns" {
  description = "Additional IAM principals that administer the key."
  type        = list(string)
}

variable "cloudwatch_logs_account_id" {
  description = "Account ID hosting the CloudWatch Logs groups that will use this CMK."
  type        = string
}

variable "tags" {
  description = "Optional tags applied to the CMK."
  type        = map(string)
  default     = {}
}
