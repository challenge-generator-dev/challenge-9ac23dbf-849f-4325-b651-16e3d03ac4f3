# Entradas del modulo raiz.
#
# Los nombres estan prefijados por dominio para evitar colisiones entre la
# configuracion de entorno, red, computo, health check y TLS. El modulo raiz
# solo compone modulos: estas variables se validan aqui y se cablean hacia
# baseline, network y compute desde main.tf. Los valores por entorno viven en
# environments/<entorno>/terraform.tfvars; nunca se versionan secretos.

variable "environment" {
  description = "Entorno de despliegue del servicio de notificaciones. Determina nombres, etiquetas y retencion de logs."
  type        = string
  default     = "dev"
  nullable    = false

  validation {
    condition     = contains(["dev", "test", "qa", "staging", "prod"], var.environment)
    error_message = "environment debe ser uno de: dev, test, qa, staging o prod."
  }
}

variable "service_name" {
  description = "Nombre logico del servicio. Se propaga a baseline, red y computo para mantener una nomenclatura consistente."
  type        = string
  default     = "notifications"
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{1,38}[a-z0-9]$", var.service_name))
    error_message = "service_name debe usar minusculas, numeros o guiones, comenzar con letra y terminar con un caracter alfanumerico."
  }
}

variable "name_prefix" {
  description = "Prefijo corto de los recursos. Permite aislar despliegues del mismo servicio dentro de una cuenta."
  type        = string
  default     = "notifications"
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{1,28}[a-z0-9]$", var.name_prefix))
    error_message = "name_prefix debe ser un identificador DNS corto, en minusculas y sin espacios."
  }
}

variable "common_tags" {
  description = "Etiquetas comunes aplicadas a todos los recursos del servicio. No deben contener secretos ni informacion sensible."
  type        = map(string)
  default     = {}
  nullable    = false

  validation {
    condition = alltrue([
      for key, value in var.common_tags :
      length(trimspace(key)) > 0 && length(key) <= 128 && length(value) <= 256
    ])
    error_message = "common_tags debe tener claves no vacias de hasta 128 caracteres y valores de hasta 256 caracteres."
  }
}

variable "log_retention_days" {
  description = "Retencion en dias del log group centralizado del servicio. Cero representa retencion indefinida en CloudWatch Logs."
  type        = number
  default     = 30
  nullable    = false

  validation {
    condition = contains(
      [0, 1, 3, 5, 7, 14, 30, 60, 90, 120, 150, 180, 365, 400, 545, 731, 1827, 2192, 2557, 2922, 3288, 3653],
      var.log_retention_days
    )
    error_message = "log_retention_days debe ser un periodo de retencion valido de CloudWatch Logs."
  }
}

variable "network_vpc_cidr" {
  description = "Bloque CIDR IPv4 de la VPC del servicio. Debe tener capacidad para todas las subredes privadas del entorno."
  type        = string
  default     = "10.0.0.0/16"
  nullable    = false

  validation {
    condition     = can(cidrnetmask(var.network_vpc_cidr))
    error_message = "network_vpc_cidr debe ser un bloque CIDR IPv4 valido, por ejemplo 10.0.0.0/16."
  }
}

variable "network_private_subnet_cidrs" {
  description = "Bloques CIDR de las subredes privadas. Se requieren al menos dos para distribuir la carga entre zonas de disponibilidad."
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
  nullable    = false

  validation {
    condition = (
      length(var.network_private_subnet_cidrs) >= 2 &&
      length(var.network_private_subnet_cidrs) <= 6 &&
      length(distinct(var.network_private_subnet_cidrs)) == length(var.network_private_subnet_cidrs) &&
      alltrue([for cidr in var.network_private_subnet_cidrs : can(cidrnetmask(cidr))])
    )
    error_message = "network_private_subnet_cidrs debe contener entre 2 y 6 CIDR IPv4 validos y sin duplicados."
  }
}

variable "network_allowed_ingress_cidrs" {
  description = "CIDR autorizados para alcanzar el balanceador interno por HTTPS. No se permite apertura publica por defecto."
  type        = list(string)
  default     = ["10.0.0.0/16"]
  nullable    = false

  validation {
    condition = (
      length(var.network_allowed_ingress_cidrs) > 0 &&
      length(distinct(var.network_allowed_ingress_cidrs)) == length(var.network_allowed_ingress_cidrs) &&
      alltrue([for cidr in var.network_allowed_ingress_cidrs : can(cidrnetmask(cidr))])
    )
    error_message = "network_allowed_ingress_cidrs debe contener uno o mas CIDR IPv4 validos y sin duplicados."
  }
}

variable "network_min_availability_zones" {
  description = "Cantidad minima de zonas utilizables exigida antes de planificar subredes privadas e instancias."
  type        = number
  default     = 2
  nullable    = false

  validation {
    condition = (
      var.network_min_availability_zones == floor(var.network_min_availability_zones) &&
      var.network_min_availability_zones >= 2 &&
      var.network_min_availability_zones <= 6
    )
    error_message = "network_min_availability_zones debe ser un numero entero entre 2 y 6."
  }
}

variable "compute_instance_type" {
  description = "Tipo de instancia EC2 para el servicio de notificaciones. Debe existir en la region configurada."
  type        = string
  default     = "t3.micro"
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]*\\.[a-z0-9]+$", var.compute_instance_type))
    error_message = "compute_instance_type debe tener el formato de una familia EC2 valida, por ejemplo t3.micro o m5.large."
  }
}

variable "compute_instance_count" {
  description = "Cantidad de instancias del servicio. El valor minimo recomendado mantiene destinos en mas de una zona."
  type        = number
  default     = 2
  nullable    = false

  validation {
    condition     = var.compute_instance_count == floor(var.compute_instance_count) && var.compute_instance_count >= 1 && var.compute_instance_count <= 6
    error_message = "compute_instance_count debe ser un numero entero entre 1 y 6."
  }
}

variable "compute_ami_id" {
  description = "AMI opcional para las instancias. Cuando es null, el modulo compute resuelve la imagen aprobada del servicio."
  type        = string
  default     = null
  nullable    = true

  validation {
    condition     = var.compute_ami_id == null ? true : can(regex("^ami-[0-9a-f]{8,17}$", var.compute_ami_id))
    error_message = "compute_ami_id debe ser null o un identificador con formato ami- seguido de caracteres hexadecimales."
  }
}

variable "compute_root_volume_size_gb" {
  description = "Tamano en GiB del volumen raiz cifrado de cada instancia. Debe soportar la imagen y los logs locales del agente."
  type        = number
  default     = 20
  nullable    = false

  validation {
    condition     = var.compute_root_volume_size_gb == floor(var.compute_root_volume_size_gb) && var.compute_root_volume_size_gb >= 8 && var.compute_root_volume_size_gb <= 512
    error_message = "compute_root_volume_size_gb debe ser un numero entero entre 8 y 512 GiB."
  }
}

variable "compute_enable_detailed_monitoring" {
  description = "Habilita monitoreo detallado de CloudWatch para las instancias. En entornos no productivos puede mantenerse deshabilitado para reducir costo."
  type        = bool
  default     = false
  nullable    = false
}

variable "application_port" {
  description = "Puerto TCP del servicio de notificaciones. La red solo lo permite desde el grupo de seguridad del balanceador."
  type        = number
  default     = 8080
  nullable    = false

  validation {
    condition     = var.application_port == floor(var.application_port) && var.application_port >= 1 && var.application_port <= 65535
    error_message = "application_port debe ser un puerto TCP entero entre 1 y 65535."
  }
}

variable "health_check_path" {
  description = "Ruta HTTP que el balanceador consulta para determinar la salud de cada instancia."
  type        = string
  default     = "/health"
  nullable    = false

  validation {
    condition     = length(var.health_check_path) >= 1 && length(var.health_check_path) <= 128 && startswith(var.health_check_path, "/")
    error_message = "health_check_path debe comenzar con / y tener entre 1 y 128 caracteres."
  }
}

variable "health_check_interval" {
  description = "Intervalo en segundos entre comprobaciones de salud del target group."
  type        = number
  default     = 30
  nullable    = false

  validation {
    condition     = var.health_check_interval == floor(var.health_check_interval) && var.health_check_interval >= 5 && var.health_check_interval <= 300
    error_message = "health_check_interval debe ser un numero entero entre 5 y 300 segundos."
  }
}

variable "health_check_timeout" {
  description = "Tiempo maximo en segundos que el balanceador espera una respuesta de salud antes de marcar el intento como fallido."
  type        = number
  default     = 5
  nullable    = false

  validation {
    condition     = var.health_check_timeout == floor(var.health_check_timeout) && var.health_check_timeout >= 2 && var.health_check_timeout <= 120
    error_message = "health_check_timeout debe ser un numero entero entre 2 y 120 segundos."
  }
}

variable "health_check_healthy_threshold" {
  description = "Cantidad de comprobaciones consecutivas exitosas necesarias para devolver una instancia al servicio."
  type        = number
  default     = 2
  nullable    = false

  validation {
    condition     = var.health_check_healthy_threshold == floor(var.health_check_healthy_threshold) && var.health_check_healthy_threshold >= 2 && var.health_check_healthy_threshold <= 10
    error_message = "health_check_healthy_threshold debe ser un numero entero entre 2 y 10."
  }
}

variable "health_check_unhealthy_threshold" {
  description = "Cantidad de comprobaciones consecutivas fallidas necesarias para retirar una instancia del balanceo."
  type        = number
  default     = 2
  nullable    = false

  validation {
    condition     = var.health_check_unhealthy_threshold == floor(var.health_check_unhealthy_threshold) && var.health_check_unhealthy_threshold >= 2 && var.health_check_unhealthy_threshold <= 10
    error_message = "health_check_unhealthy_threshold debe ser un numero entero entre 2 y 10."
  }
}

variable "health_check_matcher" {
  description = "Codigo o rango de codigos HTTP que el target group considera una respuesta saludable."
  type        = string
  default     = "200"
  nullable    = false

  validation {
    condition     = can(regex("^[1-5][0-9]{2}(-[1-5][0-9]{2})?$", var.health_check_matcher))
    error_message = "health_check_matcher debe ser un codigo HTTP de tres digitos o un rango valido, por ejemplo 200 o 200-299."
  }
}

variable "tls_certificate_arn" {
  description = "ARN del certificado de ACM que termina TLS en el listener HTTPS. Debe aprovisionarse fuera de banda por entorno."
  type        = string
  default     = null
  nullable    = true

  validation {
    condition     = var.tls_certificate_arn == null ? true : can(regex("^arn:aws[a-zA-Z-]*:acm:[a-z0-9-]+:[0-9]{12}:certificate/.+$", var.tls_certificate_arn))
    error_message = "tls_certificate_arn debe ser null o un ARN valido de un certificado de AWS Certificate Manager."
  }
}

variable "tls_policy" {
  description = "Politica de seguridad TLS aplicada al listener HTTPS. Solo se permiten politicas modernas aprobadas por el servicio."
  type        = string
  default     = "ELBSecurityPolicy-TLS13-1-2-2021-06"
  nullable    = false

  validation {
    condition = contains(
      [
        "ELBSecurityPolicy-TLS13-1-2-2021-06",
        "ELBSecurityPolicy-TLS13-1-2-Res-2021-06",
        "ELBSecurityPolicy-TLS-1-2-2017-01",
        "ELBSecurityPolicy-FS-1-2-2019-08"
      ],
      var.tls_policy
    )
    error_message = "tls_policy debe ser una politica TLS aprobada para el listener HTTPS del balanceador."
  }
}