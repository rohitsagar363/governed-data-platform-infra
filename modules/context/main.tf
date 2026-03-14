locals {
  base_name = lower(join("-", compact([var.org, var.platform, var.environment])))

  common_tags = merge(
    {
      ManagedBy   = "terraform"
      Platform    = var.platform
      Environment = var.environment
      Owner       = var.owner
      Compliance  = var.compliance
      CostCenter  = var.cost_center
    },
    var.extra_tags
  )
}
