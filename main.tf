data "aws_caller_identity" "current" {}

locals {
  flattened_account_regions = flatten([
    for account_label, account_cfg in var.account_region_configs : [
      for region_name, region_cfg in account_cfg.regions : {
        key                     = "${account_label}:${region_name}"
        account_label           = account_label
        region_name             = region_name
        region_cfg              = region_cfg
        default_logs_account_id = account_cfg.default_cloudwatch_logs_account_id
        provider_alias          = try(region_cfg.provider_alias, "default")
      }
    ]
  ])

  account_region_instances = {
    for entry in local.flattened_account_regions :
    entry.key => entry
  }

  account_region_instances_by_alias = {
    default = {
      for key, entry in local.account_region_instances :
      key => entry if entry.provider_alias == "default"
    }
    use1 = {
      for key, entry in local.account_region_instances :
      key => entry if entry.provider_alias == "use1"
    }
    use2 = {
      for key, entry in local.account_region_instances :
      key => entry if entry.provider_alias == "use2"
    }
    usw2 = {
      for key, entry in local.account_region_instances :
      key => entry if entry.provider_alias == "usw2"
    }
  }
}

module "kms_keys_default" {
  for_each = local.account_region_instances_by_alias.default

  source = "./modules/kms-key"

  providers = {
    aws = aws
  }

  region_name                = each.value.region_name
  key_alias                  = "alias/${var.alias_prefix}/${each.value.account_label}/${each.value.region_name}"
  key_description            = coalesce(each.value.region_cfg.key_description, "CloudWatch Logs CMK for ${each.value.region_name} (${each.value.account_label})")
  deletion_window_in_days    = coalesce(each.value.region_cfg.deletion_window_in_days, 30)
  enable_key_rotation        = var.enable_key_rotation
  key_admin_arns             = var.key_admin_arns
  cloudwatch_logs_account_id = coalesce(
    each.value.region_cfg.cloudwatch_logs_account_id,
    each.value.default_logs_account_id,
    data.aws_caller_identity.current.account_id
  )
}

module "kms_keys_use1" {
  for_each = local.account_region_instances_by_alias.use1

  source = "./modules/kms-key"

  providers = {
    aws = aws.use1
  }

  region_name                = each.value.region_name
  key_alias                  = "alias/${var.alias_prefix}/${each.value.account_label}/${each.value.region_name}"
  key_description            = coalesce(each.value.region_cfg.key_description, "CloudWatch Logs CMK for ${each.value.region_name} (${each.value.account_label})")
  deletion_window_in_days    = coalesce(each.value.region_cfg.deletion_window_in_days, 30)
  enable_key_rotation        = var.enable_key_rotation
  key_admin_arns             = var.key_admin_arns
  cloudwatch_logs_account_id = coalesce(
    each.value.region_cfg.cloudwatch_logs_account_id,
    each.value.default_logs_account_id,
    data.aws_caller_identity.current.account_id
  )
}

module "kms_keys_use2" {
  for_each = local.account_region_instances_by_alias.use2

  source = "./modules/kms-key"

  providers = {
    aws = aws.use2
  }

  region_name                = each.value.region_name
  key_alias                  = "alias/${var.alias_prefix}/${each.value.account_label}/${each.value.region_name}"
  key_description            = coalesce(each.value.region_cfg.key_description, "CloudWatch Logs CMK for ${each.value.region_name} (${each.value.account_label})")
  deletion_window_in_days    = coalesce(each.value.region_cfg.deletion_window_in_days, 30)
  enable_key_rotation        = var.enable_key_rotation
  key_admin_arns             = var.key_admin_arns
  cloudwatch_logs_account_id = coalesce(
    each.value.region_cfg.cloudwatch_logs_account_id,
    each.value.default_logs_account_id,
    data.aws_caller_identity.current.account_id
  )
}

module "kms_keys_usw2" {
  for_each = local.account_region_instances_by_alias.usw2

  source = "./modules/kms-key"

  providers = {
    aws = aws.usw2
  }

  region_name                = each.value.region_name
  key_alias                  = "alias/${var.alias_prefix}/${each.value.account_label}/${each.value.region_name}"
  key_description            = coalesce(each.value.region_cfg.key_description, "CloudWatch Logs CMK for ${each.value.region_name} (${each.value.account_label})")
  deletion_window_in_days    = coalesce(each.value.region_cfg.deletion_window_in_days, 30)
  enable_key_rotation        = var.enable_key_rotation
  key_admin_arns             = var.key_admin_arns
  cloudwatch_logs_account_id = coalesce(
    each.value.region_cfg.cloudwatch_logs_account_id,
    each.value.default_logs_account_id,
    data.aws_caller_identity.current.account_id
  )
}

locals {
  kms_module_instances = merge(
    module.kms_keys_default,
    module.kms_keys_use1,
    module.kms_keys_use2,
    module.kms_keys_usw2,
  )
}
