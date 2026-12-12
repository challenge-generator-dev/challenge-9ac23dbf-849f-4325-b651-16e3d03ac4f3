mock_provider "aws" {}

variables {
  environment                   = "prod"
  service_name                  = "notifications"
  name_prefix                   = "notifications"
  vpc_cidr                      = "10.40.0.0/16"
  vpc_cidr_block                = "10.40.0.0/16"
  private_subnet_cidrs          = ["10.40.1.0/24", "10.40.2.0/24"]
  availability_zones            = ["us-east-1a", "us-east-1b"]
  availability_zone_names       = ["us-east-1a", "us-east-1b"]
  allowed_cidr_blocks           = ["10.40.0.0/16"]
  allowed_ingress_cidrs         = ["10.40.0.0/16"]
  application_port              = 8080
  app_port                      = 8080
  vpc_id                        = "vpc-0123456789abcdef0"
  allowed_https_cidrs           = ["10.40.0.0/16"]
  load_balancer_security_group_id = "sg-0123456789abcdef0"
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

run "Planifica una VPC con DNS interno" {
  command = plan

  assert {
    condition     = aws_vpc.notifications.cidr_block == "10.40.0.0/16"
    error_message = "La VPC debe utilizar el bloque CIDR configurado."
  }

  assert {
    condition     = aws_vpc.notifications.enable_dns_support == true
    error_message = "La VPC debe habilitar soporte DNS."
  }

  assert {
    condition     = aws_vpc.notifications.enable_dns_hostnames == true
    error_message = "La VPC debe habilitar nombres DNS internos."
  }

  assert {
    condition     = aws_vpc.notifications.tags["Environment"] == "prod" && aws_vpc.notifications.tags["Owner"] == "platform"
    error_message = "La VPC debe propagar las etiquetas del entorno y las etiquetas comunes."
  }
}

run "Rechaza un CIDR de VPC inválido" {
  command = plan

  variables {
    vpc_cidr = "10.40.0.0/33"
  }

  expect_failures = [var.vpc_cidr]
}

run "Distribuye subredes privadas en dos zonas" {
  command = plan

  assert {
    condition     = length(aws_subnet.private) == 2
    error_message = "Deben planificarse exactamente dos subredes privadas."
  }

  assert {
    condition = toset([
      for subnet in values(aws_subnet.private) : subnet.availability_zone
    ]) == toset(["us-east-1a", "us-east-1b"])
    error_message = "Las subredes deben distribuirse entre dos zonas de disponibilidad distintas."
  }

  assert {
    condition = toset([
      for subnet in values(aws_subnet.private) : subnet.cidr_block
    ]) == toset(["10.40.1.0/24", "10.40.2.0/24"])
    error_message = "Cada subred debe conservar su bloque CIDR configurado."
  }

  assert {
    condition = alltrue([
      for subnet in values(aws_subnet.private) : subnet.map_public_ip_on_launch == false
    ])
    error_message = "Las subredes privadas no deben asignar direcciones IP públicas automáticamente."
  }
}

run "Rechaza una topología de una sola zona" {
  command = plan

  variables {
    private_subnets = {
      "private-a" = {
        cidr_block        = "10.40.1.0/24"
        availability_zone = "us-east-1a"
      }
    }
  }

  expect_failures = [var.private_subnets]
}

run "Limita el balanceador a HTTPS autorizado" {
  command = plan

  variables {
    allowed_https_cidrs = ["10.40.0.0/16", "172.16.0.0/16"]
    app_port            = 8080
  }

  assert {
    condition     = length(aws_security_group.load_balancer.ingress) == 1
    error_message = "El balanceador debe tener una única regla de entrada."
  }

  assert {
    condition     = one(aws_security_group.load_balancer.ingress).from_port == 443 && one(aws_security_group.load_balancer.ingress).to_port == 443
    error_message = "La única entrada del balanceador debe utilizar el puerto TCP 443."
  }

  assert {
    condition     = one(aws_security_group.load_balancer.ingress).protocol == "tcp"
    error_message = "La entrada HTTPS debe utilizar protocolo TCP."
  }

  assert {
    condition = (
      length(one(aws_security_group.load_balancer.ingress).cidr_blocks) == 2 &&
      contains(one(aws_security_group.load_balancer.ingress).cidr_blocks, "10.40.0.0/16") &&
      contains(one(aws_security_group.load_balancer.ingress).cidr_blocks, "172.16.0.0/16")
    )
    error_message = "La entrada HTTPS debe limitarse exactamente a los CIDR autorizados."
  }

  assert {
    condition     = length(aws_security_group.load_balancer.egress) == 1
    error_message = "El balanceador debe tener una única regla de salida."
  }

  assert {
    condition = (
      one(aws_security_group.load_balancer.egress).from_port == 8080 &&
      one(aws_security_group.load_balancer.egress).to_port == 8080 &&
      one(aws_security_group.load_balancer.egress).protocol == "tcp" &&
      contains(one(aws_security_group.load_balancer.egress).cidr_blocks, "10.40.0.0/16")
    )
    error_message = "La salida debe dirigirse únicamente al puerto de aplicación dentro del CIDR de la VPC."
  }
}

run "Bloquea la exposición pública de HTTPS" {
  command = plan

  variables {
    allowed_https_cidrs = ["0.0.0.0/0"]
  }

  expect_failures = [var.allowed_https_cidrs]
}

run "Restringe el acceso a las instancias" {
  command = plan

  variables {
    app_port                        = 8080
    load_balancer_security_group_id = "sg-0123456789abcdef0"
  }

  assert {
    condition     = length(aws_security_group.service.ingress) == 1
    error_message = "Las instancias deben tener una única regla de entrada."
  }

  assert {
    condition     = one(aws_security_group.service.ingress).from_port == 8080 && one(aws_security_group.service.ingress).to_port == 8080
    error_message = "La única entrada de las instancias debe utilizar el puerto de aplicación."
  }

  assert {
    condition     = one(aws_security_group.service.ingress).protocol == "tcp"
    error_message = "La entrada del servicio debe utilizar protocolo TCP."
  }

  assert {
    condition = (
      length(one(aws_security_group.service.ingress).security_groups) == 1 &&
      contains(one(aws_security_group.service.ingress).security_groups, "sg-0123456789abcdef0") &&
      length(one(aws_security_group.service.ingress).cidr_blocks) == 0
    )
    error_message = "La entrada debe originarse exclusivamente en el grupo de seguridad del balanceador, sin CIDR públicos ni SSH."
  }
}

run "Rechaza un puerto de aplicación inválido" {
  command = plan

  variables {
    app_port = 0
  }

  expect_failures = [var.app_port]
}