locals {
  load_balancer_subnet_ids = length(var.load_balancer_subnet_ids) > 0 ? distinct(var.load_balancer_subnet_ids) : distinct(var.private_subnet_ids)
  load_balancer_security_group_ids = compact([
    var.load_balancer_security_group_id
  ])
  load_balancer_name = trim(
    substr(lower("${var.name_prefix}-${var.environment}-notifications-alb"), 0, 32),
    "-"
  )
  effective_application_port = var.app_port != 8080 ? var.app_port : var.application_port

  load_balancer_health_check = {
    enabled             = true
    path                = var.health_check_path
    port                = "traffic-port"
    protocol            = "HTTP"
    interval            = var.health_check_interval
    timeout             = var.health_check_timeout
    healthy_threshold   = var.health_check_healthy_threshold
    unhealthy_threshold = var.health_check_unhealthy_threshold
    matcher             = var.health_check_matcher
  }
}

resource "aws_lb" "notifications" {
  name                       = local.load_balancer_name
  internal                   = true
  load_balancer_type         = "application"
  ip_address_type            = "ipv4"
  security_groups            = local.load_balancer_security_group_ids
  subnets                    = local.load_balancer_subnet_ids
  drop_invalid_header_fields = true
  enable_deletion_protection = var.environment == "prod"
  enable_http2               = true
  idle_timeout               = 60
  desync_mitigation_mode     = "defensive"

  tags = merge(local.base_tags, {
    Name      = local.load_balancer_name
    Component = "load-balancer"
  })

  lifecycle {
    precondition {
      condition     = length(local.load_balancer_subnet_ids) >= 2
      error_message = "El balanceador interno requiere al menos dos subredes privadas para distribuir el tráfico entre zonas."
    }

    precondition {
      condition     = var.load_balancer_security_group_id == null ? true : can(regex("^sg-[0-9a-zA-Z]+$", var.load_balancer_security_group_id))
      error_message = "load_balancer_security_group_id debe ser un identificador de security group válido."
    }

    precondition {
      condition     = var.health_check_timeout <= var.health_check_interval
      error_message = "El health check del balanceador requiere un timeout menor o igual al intervalo configurado."
    }
  }
}