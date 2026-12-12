mock_provider "aws" {
  mock_data "aws_availability_zones" {
    defaults = {
      id       = "us-east-1"
      names    = ["us-east-1a", "us-east-1b", "us-east-1c"]
      zone_ids = ["use1-az1", "use1-az2", "use1-az4"]
    }
  }
}

run "Descubre zonas disponibles y suficientes" {
  command = plan

  module {
    source = "../../modules/baseline"
  }

  variables {
    environment             = "prod"
    min_availability_zones = 2
  }

  assert {
    condition = (
      length(data.aws_availability_zones.available.names) >= 2 &&
      length(data.aws_availability_zones.available.zone_ids) >= 2 &&
      toset(data.aws_availability_zones.available.names) == toset([
        "us-east-1a",
        "us-east-1b",
        "us-east-1c"
      ])
    )
    error_message = "El baseline debe publicar únicamente zonas utilizables y suficientes para el despliegue."
  }
}

run "Detiene el plan si faltan zonas" {
  command = plan

  module {
    source = "../../modules/baseline"
  }

  variables {
    environment             = "prod"
    min_availability_zones = 2
  }

  override_data {
    target = data.aws_availability_zones.available
    values = {
      id       = "us-east-1"
      names    = ["us-east-1a"]
      zone_ids = ["use1-az1"]
    }
  }

  expect_failures = [
    data.aws_availability_zones.available
  ]
}

run "Rechaza un mínimo de zonas inválido" {
  command = plan

  module {
    source = "../../modules/baseline"
  }

  variables {
    min_availability_zones = 1
  }

  expect_failures = [
    var.min_availability_zones
  ]
}

run "Crea un log group gobernado por entorno" {
  command = apply

  module {
    source = "../../modules/baseline"
  }

  variables {
    environment            = "prod"
    log_retention_in_days = 30
    common_tags = {
      Owner = "platform-team"
    }
  }

  assert {
    condition     = aws_cloudwatch_log_group.notifications.name == "/aws/notifications/prod"
    error_message = "El log group debe incluir el servicio y el entorno en su nombre."
  }

  assert {
    condition     = aws_cloudwatch_log_group.notifications.retention_in_days == 30
    error_message = "La retención efectiva del log group debe ser de 30 días."
  }

  assert {
    condition = (
      aws_cloudwatch_log_group.notifications.tags["Environment"] == "prod" &&
      aws_cloudwatch_log_group.notifications.tags["Service"] == "notifications" &&
      aws_cloudwatch_log_group.notifications.tags["Owner"] == "platform-team"
    )
    error_message = "El log group debe propagar las etiquetas comunes y las etiquetas de gobierno del servicio."
  }
}

run "Rechaza una retención no permitida" {
  command = plan

  module {
    source = "../../modules/baseline"
  }

  variables {
    environment            = "prod"
    log_retention_in_days = 2
  }

  expect_failures = [
    var.log_retention_in_days
  ]
}