locals {
  name = "${var.project}-${var.environment}"

  tags = merge(
    {
      Project     = var.project
      Environment = var.environment
      ManagedBy   = "terraform"
    },
    var.extra_tags
  )
}

module "network" {
  source = "../../modules/network"

  name                    = local.name
  region                  = var.region
  vpc_cidr                = var.vpc_cidr
  az_count                = var.az_count
  single_nat_gateway      = var.single_nat_gateway
  flow_log_retention_days = var.flow_log_retention_days
}

module "web" {
  source = "../../modules/web"

  name    = local.name
  project = var.project
  tags    = local.tags

  vpc_id             = module.network.vpc_id
  public_subnet_ids  = module.network.public_subnet_ids
  private_subnet_ids = module.network.private_subnet_ids

  instance_type           = var.instance_type
  architecture            = var.architecture
  asg_min                 = var.asg_min
  asg_max                 = var.asg_max
  asg_desired             = var.asg_desired
  app_port                = var.app_port
  health_check_path       = var.health_check_path
  site_repo_url           = var.site_repo_url
  site_version            = var.site_version
  certificate_arn         = var.certificate_arn
  alb_deletion_protection = var.alb_deletion_protection

  # Servers need the NAT routes to exist before they boot and install nginx.
  depends_on = [module.network]
}

module "monitoring" {
  source = "../../modules/monitoring"

  name                    = local.name
  alarm_email             = var.alarm_email
  alb_arn_suffix          = module.web.alb_arn_suffix
  target_group_arn_suffix = module.web.target_group_arn_suffix
  asg_name                = module.web.asg_name
}
