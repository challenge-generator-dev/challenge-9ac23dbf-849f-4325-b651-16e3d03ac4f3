terraform {
  required_version = ">= 1.9.0, < 2.0.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "= 5.100.0"
    }
  }
}

resource "aws_vpc" "notifications" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = merge(var.common_tags, {
    Name = "${var.name_prefix}-vpc"
  })
}

resource "aws_subnet" "private" {
  count             = length(var.private_subnet_cidrs)
  vpc_id            = aws_vpc.notifications.id
  cidr_block        = var.private_subnet_cidrs[count.index]
  availability_zone = var.availability_zones[count.index]

  tags = merge(var.common_tags, {
    Name = "${var.name_prefix}-private-${count.index}"
  })
}

resource "aws_security_group" "service" {
  name        = "${var.name_prefix}-service"
  description = "Acceso HTTPS y trafico de aplicacion del servicio de notificaciones"
  vpc_id      = aws_vpc.notifications.id

  ingress {
    description = "HTTPS desde redes permitidas"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = var.allowed_https_cidrs
  }

  ingress {
    description = "Puerto de aplicacion desde redes permitidas"
    from_port   = var.application_port
    to_port     = var.application_port
    protocol    = "tcp"
    cidr_blocks = var.allowed_https_cidrs
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(var.common_tags, {
    Name = "${var.name_prefix}-service"
  })
}

resource "aws_instance" "notifications" {
  count                  = var.instance_count
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.private[count.index % length(aws_subnet.private)].id
  vpc_security_group_ids = [aws_security_group.service.id]

  tags = merge(var.common_tags, {
    Name = "${var.name_prefix}-notifications-${count.index}"
  })
}

resource "aws_lb" "notifications" {
  name               = "${var.name_prefix}-lb"
  internal           = true
  load_balancer_type = "application"
  security_groups    = [aws_security_group.service.id]
  subnets            = aws_subnet.private[*].id

  tags = merge(var.common_tags, {
    Name = "${var.name_prefix}-lb"
  })
}