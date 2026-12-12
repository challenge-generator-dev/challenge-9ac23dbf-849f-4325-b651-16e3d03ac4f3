mock_provider "aws" {}

variables {
  environment          = "prod"
  service_name         = "notifications"
  name_prefix          = "notifications"
  vpc_cidr             = "10.40.0.0/16"
  vpc_cidr_block       = "10.40.0.0/16"
  private_subnet_cidrs = ["10.40.1.0/24", "10.40.2.0/24"]
  availability_zones   = ["us-east-1a", "us-east-1b"]
  allowed_cidr_blocks  = ["10.40.0.0/16"]
  application_port     = 8080
  app_port             = 8080
  vpc_id               = "vpc-0123456789abcdef0"
  allowed_https_cidrs  = ["10.40.0.0/16"]
  load_balancer_security_group_id = "sg-0123456789abcdef0"
  health_check_path    = "/health"
  instance_ids = {
    "notifications-a" = "i-0123456789abcdef0"
  }
  target_group_arn = "arn:aws:elasticloadbalancing:us-east-1:123456789012:targetgroup/notifications/0123456789abcdef"
  load_balancer_arn = "arn:aws:elasticloadbalancing:us-east-1:123456789012:loadbalancer/app/notifications-internal/1234567890abcdef"
  certificate_arn   = "arn:aws:acm:us-east-1:123456789012:certificate/12345678-1234-1234-1234-123456789012"
  tls_policy        = "ELBSecurityPolicy-TLS13-1-2-2021-06"
  common_tags = {
    Owner      = "platform"
    CostCenter = "CC-100"
  }
  tags = {}
  private_subnets = {
    "private-a" = {
      cidr_block        = "10.40.1.0/24"
      availability_zone = "us-east-1a"
    }
    "private-b" = {
      cidr_block        = "10.40.2.0/24"
      availability_zone = "us-east-1b"
    }
  }
}

run "Configura un target group con health check" {
  command = plan

  variables {
    app_port          = 8080
    health_check_path = "/health"
  }

  assert {
    condition     = aws_lb_target_group.notifications.target_type == "instance"
    error_message = "El target group debe registrar destinos de tipo instance."
  }

  assert {
    condition     = aws_lb_target_group.notifications.protocol == "HTTP"
    error_message = "El target group debe utilizar protocolo HTTP."
  }

  assert {
    condition     = aws_lb_target_group.notifications.port == 8080
    error_message = "El target group debe utilizar el puerto de aplicación 8080."
  }

  assert {
    condition     = aws_lb_target_group.notifications.vpc_id == "vpc-0123456789abcdef0"
    error_message = "El target group debe pertenecer a la VPC configurada."
  }

  assert {
    condition     = one(aws_lb_target_group.notifications.health_check).protocol == "HTTP"
    error_message = "El health check debe utilizar protocolo HTTP."
  }

  assert {
    condition     = one(aws_lb_target_group.notifications.health_check).path == "/health"
    error_message = "El health check debe consultar la ruta /health."
  }

  assert {
    condition = (
      one(aws_lb_target_group.notifications.health_check).interval == 30 &&
      one(aws_lb_target_group.notifications.health_check).timeout == 5 &&
      one(aws_lb_target_group.notifications.health_check).healthy_threshold == 2 &&
      one(aws_lb_target_group.notifications.health_check).unhealthy_threshold == 2
    )
    error_message = "El health check debe aplicar los umbrales configurados."
  }
}

run "Rechaza una ruta de health check inválida" {
  command = plan

  variables {
    health_check_path = "health"
  }

  expect_failures = [var.health_check_path]
}

run "Registra una instancia por attachment" {
  command = apply

  variables {
    instance_ids = {
      "notifications-a" = "i-0123456789abcdef0"
      "notifications-b" = "i-0fedcba9876543210"
    }
    target_group_arn = "arn:aws:elasticloadbalancing:us-east-1:123456789012:targetgroup/notifications/0123456789abcdef"
    app_port         = 8080
  }

  assert {
    condition     = length(aws_lb_target_group_attachment.notifications) == 2
    error_message = "Debe crearse un attachment por cada instancia configurada."
  }

  assert {
    condition = toset(keys(aws_lb_target_group_attachment.notifications)) == toset([
      "notifications-a",
      "notifications-b"
    ])
    error_message = "Las claves de los attachments deben corresponder uno a uno con las claves de instance_ids."
  }

  assert {
    condition     = aws_lb_target_group_attachment.notifications["notifications-a"].target_id == "i-0123456789abcdef0"
    error_message = "El attachment notifications-a debe apuntar a su instancia correspondiente."
  }

  assert {
    condition     = aws_lb_target_group_attachment.notifications["notifications-b"].target_id == "i-0fedcba9876543210"
    error_message = "El attachment notifications-b debe apuntar a su instancia correspondiente."
  }

  assert {
    condition = alltrue([
      for attachment in values(aws_lb_target_group_attachment.notifications) :
      attachment.port == 8080 &&
      attachment.target_group_arn == "arn:aws:elasticloadbalancing:us-east-1:123456789012:targetgroup/notifications/0123456789abcdef"
    ])
    error_message = "Todos los attachments deben usar el puerto de aplicación y el target group configurado."
  }
}

run "Rechaza un registro sin instancias" {
  command = plan

  variables {
    instance_ids = {}
  }

  expect_failures = [var.instance_ids]
}

run "Termina TLS y reenvía al target group" {
  command = plan

  variables {
    load_balancer_arn = "arn:aws:elasticloadbalancing:us-east-1:123456789012:loadbalancer/app/notifications-internal/1234567890abcdef"
    target_group_arn  = "arn:aws:elasticloadbalancing:us-east-1:123456789012:targetgroup/notifications/0123456789abcdef"
    certificate_arn   = "arn:aws:acm:us-east-1:123456789012:certificate/12345678-1234-1234-1234-123456789012"
    tls_policy        = "ELBSecurityPolicy-TLS13-1-2-2021-06"
  }

  assert {
    condition     = aws_lb_listener.https[0].load_balancer_arn == "arn:aws:elasticloadbalancing:us-east-1:123456789012:loadbalancer/app/notifications-internal/1234567890abcdef"
    error_message = "El listener debe asociarse al balanceador configurado."
  }

  assert {
    condition     = aws_lb_listener.https[0].port == 443 && aws_lb_listener.https[0].protocol == "HTTPS"
    error_message = "El listener debe terminar HTTPS en el puerto 443."
  }

  assert {
    condition     = aws_lb_listener.https[0].ssl_policy == "ELBSecurityPolicy-TLS13-1-2-2021-06"
    error_message = "El listener debe aplicar la política TLS aprobada."
  }

  assert {
    condition     = aws_lb_listener.https[0].certificate_arn == "arn:aws:acm:us-east-1:123456789012:certificate/12345678-1234-1234-1234-123456789012"
    error_message = "El listener debe utilizar el certificado ACM configurado."
  }

  assert {
    condition     = one(aws_lb_listener.https[0].default_action).type == "forward"
    error_message = "La acción predeterminada del listener debe reenviar el tráfico."
  }

  assert {
    condition     = one(aws_lb_listener.https[0].default_action).target_group_arn == "arn:aws:elasticloadbalancing:us-east-1:123456789012:targetgroup/notifications/0123456789abcdef"
    error_message = "El reenvío predeterminado debe dirigirse al target group configurado."
  }
}

run "Rechaza un certificado inválido" {
  command = plan

  variables {
    certificate_arn = "certificado-invalido"
  }

  expect_failures = [var.certificate_arn]
}