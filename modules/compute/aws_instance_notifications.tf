data "aws_ami" "amazon_linux_2023" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }

  filter {
    name   = "state"
    values = ["available"]
  }
}

locals {
  base_tags = merge(
    {
      Environment = var.environment
      Service     = var.service_name
      ManagedBy   = "Terraform"
    },
    var.common_tags,
    var.tags
  )

  instance_subnet_ids         = distinct(var.private_subnet_ids)
  instance_ami_id             = var.ami_id != null ? var.ami_id : data.aws_ami.amazon_linux_2023.id
  instance_security_group_ids = compact([var.service_security_group_id])
  instance_name_prefix        = "${var.name_prefix}-${var.environment}-notifications"
}

resource "aws_instance" "notifications" {
  for_each = { for index, subnet_id in local.instance_subnet_ids : subnet_id => index }

  ami                         = local.instance_ami_id
  instance_type               = var.instance_type
  subnet_id                   = each.key
  vpc_security_group_ids      = local.instance_security_group_ids
  associate_public_ip_address = false
  ebs_optimized               = var.ebs_optimized
  monitoring                  = var.detailed_monitoring

  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 1
    instance_metadata_tags      = "enabled"
  }

  root_block_device {
    volume_size           = var.root_volume_size
    volume_type           = var.root_volume_type
    encrypted             = true
    kms_key_id            = var.ebs_kms_key_id
    delete_on_termination = true

    tags = merge(local.base_tags, {
      Name = "${local.instance_name_prefix}-root-${each.value}"
    })
  }

  tags = merge(local.base_tags, {
    Name = "${local.instance_name_prefix}-${each.value}"
    Role = "notifications-worker"
  })

  lifecycle {
    precondition {
      condition     = length(local.instance_subnet_ids) >= 2
      error_message = "El servicio de notificaciones requiere al menos dos subredes privadas para mantener una instancia por zona."
    }

    precondition {
      condition     = var.service_security_group_id == null ? true : can(regex("^sg-[0-9a-zA-Z]+$", var.service_security_group_id))
      error_message = "service_security_group_id debe ser un identificador de security group válido."
    }
  }
}

locals {
  instance_ids = { for subnet_id, instance in aws_instance.notifications : subnet_id => instance.id }
}