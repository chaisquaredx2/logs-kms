output "kms_keys" {
  description = "Attributes for every regional KMS CMK managed by this configuration."
  value = {
    for account_label, _ in var.account_region_configs :
    account_label => {
      for key, mod in local.kms_module_instances :
      local.account_region_instances[key].region_name => {
        key_id    = mod.key_id
        key_arn   = mod.key_arn
        alias_arn = mod.alias_arn
      }
      if local.account_region_instances[key].account_label == account_label
    }
  }
}
