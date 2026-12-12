# Segmenta las instancias, define el destino del balanceador y publica el listener HTTPS.
variable "load_balancer_security_group_id" {
  description = "Identificador opcional del grupo de seguridad del balanceador. Si es null se utiliza el grupo administrado por este módulo."
  type        = string
  default     = null
  nullable    = true

  validation {
    condition     = var.load_balancer_security_group_id == null ? true : can(regex("^sg-[0-9a-zA-Z]+$", var.load_balancer_security_group_id))
    error_message = "load_balancer_security_group_id debe ser null o un identificador con formato sg- seguido de caracteres alfanuméricos."
  }
}

variable "health_check_path" {
  description = "Ruta HTTP que el balanceador consulta para determinar la salud de las instancias."
  type        = string
  default     = "/health"
  nullable    = false

  validation {
    condition     = can(regex("^/[^\\s]*$", var.health_check_path)) && length(var.health_check_path) <= 1024
    error_message = "health_check_path debe comenzar con / y no puede contener espacios; el formato requerido es una ruta HTTP como /health."
  }
}

variable "health_check_interval" {
  description = "Intervalo en segundos entre comprobaciones de salud del target group."
  type        = number
  default     = 30
  nullable    = false

  validation {
    condition     = var.health_check_interval == floor(var.health_check_interval) && var.health_check_interval >= 5 && var.health_check_interval <= 300
    error_message = "health_check_interval debe ser un entero entre 5 y 300 segundos."
  }
}

variable "health_check_timeout" {
  description = "Tiempo máximo en segundos que el balanceador espera una respuesta de salud."
  type        = number
  default     = 5
  nullable    = false

  validation {
    condition     = var.health_check_timeout == floor(var.health_check_timeout) && var.health_check_timeout >= 2 && var.health_check_timeout <= 120
    error_message = "health_check_timeout debe ser un entero entre 2 y 120 segundos."
  }
}

variable "health_check_healthy_threshold" {
  description = "Cantidad de respuestas correctas consecutivas necesarias para marcar una instancia como saludable."
  type        = number
  default     = 2
  nullable    = false

  validation {
    condition     = var.health_check_healthy_threshold == floor(var.health_check_healthy_threshold) && var.health_check_healthy_threshold >= 2 && var.health_check_healthy_threshold <= 10
    error_message = "health_check_healthy_threshold debe ser un entero entre 2 y 10."
  }
}

variable "health_check_unhealthy_threshold" {
  description = "Cantidad de respuestas fallidas consecutivas necesarias para marcar una instancia como no saludable."
  type        = number
  default     = 2
  nullable    = false

  validation {
    condition     = var.health_check_unhealthy_threshold == floor(var.health_check_unhealthy_threshold) && var.health_check_unhealthy_threshold >= 2 && var.health_check_unhealthy_threshold <= 10
    error_message = "health_check_unhealthy_threshold debe ser un entero entre 2 y 10."
  }
}

variable "health_check_matcher" {
  description = "Código o rango de códigos HTTP que representa una respuesta saludable."
  type        = string
  default     = "200"
  nullable    = false

  validation {
    condition     = can(regex("^[0-9]{3}(-[0-9]{3})?$", var.health_check_matcher))
    error_message = "health_check_matcher debe ser un código HTTP de tres dígitos o un rango como 200-299."
  }
}

variable "instance_ids" {
  description = "Mapa de claves lógicas a identificadores de instancias que deben registrarse en el target group. Null omite los registros; un mapa vacío no es válido."
  type        = map(string)
  default     = null
  nullable    = true

  validation {
    condition = (
      var.instance_ids == null || (
        length(var.instance_ids) > 0 &&
        alltrue([
          for key, instance_id in var.instance_ids :
          length(trimspace(key)) > 0 && can(regex("^i-[0-9a-zA-Z]+$", instance_id))
        ])
      )
    )
    error_message = "instance_ids debe ser null o un mapa no vacío con claves válidas e identificadores de instancia con formato i- seguido de caracteres alfanuméricos."
  }
}

variable "target_group_arn" {
  description = "ARN opcional de un target group existente. Si es null se utiliza el target group administrado por este módulo."
  type        = string
  default     = null
  nullable    = true

  validation {
    condition     = var.target_group_arn == null ? true : can(regex("^arn:aws[a-zA-Z-]*:elasticloadbalancing:[a-z0-9-]+:[0-9]{12}:targetgroup/.+$", var.target_group_arn))
    error_message = "target_group_arn debe ser null o un ARN válido de target group de Elastic Load Balancing."
  }
}

variable "load_balancer_arn" {
  description = "ARN opcional del balanceador que publica el listener HTTPS. Cuando se omite, el listener no se planifica."
  type        = string
  default     = null
  nullable    = true

  validation {
    condition     = var.load_balancer_arn == null ? true : can(regex("^arn:aws[a-zA-Z-]*:elasticloadbalancing:[a-z0-9-]+:[0-9]{12}:loadbalancer/.+$", var.load_balancer_arn))
    error_message = "load_balancer_arn debe ser null o un ARN válido de balanceador de Elastic Load Balancing."
  }
}

variable "certificate_arn" {
  description = "ARN del certificado ACM utilizado para terminar TLS en el listener HTTPS."
  type        = string
  default     = null
  nullable    = true

  validation {
    condition     = var.certificate_arn == null ? true : can(regex("^arn:aws[a-zA-Z-]*:acm:[a-z0-9-]+:[0-9]{12}:certificate/[A-Za-z0-9-]+$", var.certificate_arn))
    error_message = "certificate_arn debe ser null o un ARN válido de certificado de AWS Certificate Manager."
  }
}

variable "tls_policy" {
  description = "Política TLS aprobada para el listener HTTPS del balanceador."
  type        = string
  default     = "ELBSecurityPolicy-TLS13-1-2-2021-06"
  nullable    = false

  validation {
    condition = contains(
      [
        "ELBSecurityPolicy-TLS13-1-2-2021-06",
        "ELBSecurityPolicy-TLS13-1-2-Res-2021-06",
        "ELBSecurityPolicy-TLS-1-2-2017-01",
        "ELBSecurityPolicy-TLS-1-2-Ext-2018-06"
      ],
      var.tls_policy
    )
    error_message = "tls_policy debe ser una política TLS aprobada compatible con TLS 1.2 o superior."
  }
}

locals {
  network_vpc_id = null # TODO(reto): var.vpc_id != null ? var.vpc_id : aws_vpc.notifications.id
  effective_load_balancer_sg_id = null # TODO(reto): var.load_balancer_security_group_id != null ? var.load_balancer_security_group_id : aws_security_group.load_balancer.id
  effective_target_group_arn = null # TODO(reto): var.target_group_arn != null ? var.target_group_arn : aws_lb_target_group.notifications.arn
  listener_prerequisites_present = var.load_balancer_arn != null && var.certificate_arn != null
}

# TODO(reto): implementa este bloque
# resource "aws_security_group" "service" {
# }

# TODO(reto): implementa este bloque
# resource "aws_lb_target_group" "notifications" {
# }

# TODO(reto): implementa este bloque
# resource "aws_lb_target_group_attachment" "notifications" {
# }

# TODO(reto): implementa este bloque
# resource "aws_lb_listener" "https" {
# }