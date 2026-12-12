locals {
  common_tags = merge(
    {
      Environment = var.environment
      Service     = var.service_name
      ManagedBy   = "Terraform"
    },
    var.common_tags
  )
}

module "baseline" {
  source = "./modules/baseline"

  environment            = var.environment
  service_name           = var.service_name
  name_prefix            = var.name_prefix
  min_availability_zones = var.network_min_availability_zones
  log_retention_days     = var.log_retention_days
  log_retention_in_days  = var.log_retention_days
  common_tags            = local.common_tags
  tags                   = {}
}

module "network" {
  source = "./modules/network"

  environment             = var.environment
  service_name            = var.service_name
  name_prefix             = var.name_prefix
  vpc_cidr                = var.network_vpc_cidr
  vpc_cidr_block          = var.network_vpc_cidr
  private_subnet_cidrs    = var.network_private_subnet_cidrs
  availability_zones      = module.baseline.availability_zone_names
  availability_zone_names = module.baseline.availability_zone_names
  allowed_cidr_blocks     = var.network_allowed_ingress_cidrs
  allowed_ingress_cidrs   = var.network_allowed_ingress_cidrs
  allowed_https_cidrs     = var.network_allowed_ingress_cidrs
  application_port        = var.application_port
  app_port                = var.application_port
  common_tags             = module.baseline.common_tags
  tags                    = {}

  health_check_path               = var.health_check_path
  health_check_interval           = var.health_check_interval
  health_check_timeout            = var.health_check_timeout
  health_check_healthy_threshold  = var.health_check_healthy_threshold
  health_check_unhealthy_threshold = var.health_check_unhealthy_threshold
  health_check_matcher            = var.health_check_matcher

  instance_ids      = module.compute.instance_ids
  load_balancer_arn = module.compute.load_balancer_arn
  certificate_arn   = var.tls_certificate_arn
  tls_policy        = var.tls_policy
}

module "compute" {
  source = "./modules/compute"

  environment                   = var.environment
  service_name                  = var.service_name
  name_prefix                   = var.name_prefix
  common_tags                   = module.baseline.common_tags
  tags                          = {}
  vpc_id                        = module.network.vpc_id
  private_subnet_ids            = module.network.private_subnet_ids
  load_balancer_subnet_ids      = module.network.private_subnet_ids
  service_security_group_id     = module.network.service_security_group_id
  load_balancer_security_group_id = module.network.load_balancer_security_group_id
  instance_type                 = var.compute_instance_type
  ami_id                        = var.compute_ami_id
  root_volume_size              = var.compute_root_volume_size_gb
  root_volume_type              = "gp3"
  detailed_monitoring           = var.compute_enable_detailed_monitoring
  ebs_optimized                 = true
  application_port              = var.application_port
  app_port                      = var.application_port

  health_check_path                = var.health_check_path
  health_check_interval            = var.health_check_interval
  health_check_timeout             = var.health_check_timeout
  health_check_healthy_threshold   = var.health_check_healthy_threshold
  health_check_unhealthy_threshold = var.health_check_unhealthy_threshold
  health_check_matcher             = var.health_check_matcher

  certificate_arn = var.tls_certificate_arn
  tls_policy      = var.tls_policy
  listener_port   = 443
}