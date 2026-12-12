variable "environment" {
  description = "Entorno de la topología de red. Se utiliza en nombres, etiquetas y validaciones de los recursos de red."
  type        = string
  default     = "dev"
  nullable    = false

  validation {
    condition     = contains(["dev", "test", "qa", "staging", "prod"], var.environment)
    error_message = "environment debe ser uno de: dev, test, qa, staging o prod."
  }
}

variable "service_name" {
  description = "Nombre del servicio propietario de la VPC, las subredes privadas y los grupos de seguridad."
  type        = string
  default     = "notifications"
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{1,38}[a-z0-9]$", var.service_name))
    error_message = "service_name debe usar minúsculas, números o guiones, comenzar con letra y terminar con un carácter alfanumérico."
  }
}

variable "name_prefix" {
  description = "Prefijo utilizado para nombrar los recursos de red y evitar colisiones entre despliegues del mismo servicio."
  type        = string
  default     = "notifications"
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{1,28}[a-z0-9]$", var.name_prefix))
    error_message = "name_prefix debe ser un identificador corto en minúsculas, sin espacios ni caracteres especiales."
  }
}

variable "vpc_cidr" {
  description = "Bloque CIDR IPv4 de la VPC del servicio. Debe ser válido y tener capacidad suficiente para las subredes privadas."
  type        = string
  default     = "10.0.0.0/16"
  nullable    = false

  validation {
    condition     = can(cidrnetmask(var.vpc_cidr))
    error_message = "vpc_cidr debe ser un bloque CIDR IPv4 válido, por ejemplo 10.0.0.0/16."
  }
}

variable "vpc_cidr_block" {
  description = "Alias de compatibilidad para vpc_cidr, alineado con el nombre del atributo del recurso aws_vpc."
  type        = string
  default     = "10.0.0.0/16"
  nullable    = false

  validation {
    condition     = can(cidrnetmask(var.vpc_cidr_block))
    error_message = "vpc_cidr_block debe ser un bloque CIDR IPv4 válido."
  }
}

variable "private_subnet_cidrs" {
  description = "Bloques CIDR de las subredes privadas. Se requiere al menos uno por zona para mantener alta disponibilidad y no se asignan direcciones IP públicas."
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
  nullable    = false

  validation {
    condition = (
      length(var.private_subnet_cidrs) >= 2 &&
      length(var.private_subnet_cidrs) <= 6 &&
      length(distinct(var.private_subnet_cidrs)) == length(var.private_subnet_cidrs) &&
      alltrue([for cidr in var.private_subnet_cidrs : can(cidrnetmask(cidr))]) &&
      length(var.private_subnet_cidrs) <= length(var.availability_zones)
    )
    error_message = "private_subnet_cidrs debe contener entre 2 y 6 CIDR válidos, únicos, y no puede superar la cantidad de zonas disponibles."
  }
}

variable "availability_zones" {
  description = "Zonas disponibles recibidas desde el baseline. Su orden determina la ubicación de cada subred privada."
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b"]
  nullable    = false

  validation {
    condition = (
      length(var.availability_zones) >= 2 &&
      length(distinct(var.availability_zones)) == length(var.availability_zones) &&
      alltrue([for zone in var.availability_zones : length(trimspace(zone)) > 0]) &&
      length(var.availability_zones) >= length(var.private_subnet_cidrs)
    )
    error_message = "availability_zones debe contener al menos dos zonas únicas y cubrir todas las subredes privadas solicitadas."
  }
}

variable "availability_zone_names" {
  description = "Alias de compatibilidad para availability_zones, útil cuando el módulo raíz conecta directamente la salida homónima del baseline."
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b"]
  nullable    = false

  validation {
    condition = (
      length(var.availability_zone_names) >= 2 &&
      length(distinct(var.availability_zone_names)) == length(var.availability_zone_names) &&
      alltrue([for zone in var.availability_zone_names : length(trimspace(zone)) > 0])
    )
    error_message = "availability_zone_names debe contener al menos dos nombres de zona válidos y únicos."
  }
}

variable "allowed_cidr_blocks" {
  description = "Bloques CIDR autorizados para alcanzar el balanceador interno. Deben representar redes conocidas y no credenciales ni secretos."
  type        = list(string)
  default     = ["10.0.0.0/16"]
  nullable    = false

  validation {
    condition = (
      length(var.allowed_cidr_blocks) > 0 &&
      length(distinct(var.allowed_cidr_blocks)) == length(var.allowed_cidr_blocks) &&
      alltrue([for cidr in var.allowed_cidr_blocks : can(cidrnetmask(cidr))])
    )
    error_message = "allowed_cidr_blocks debe contener uno o más CIDR IPv4 válidos y sin duplicados."
  }
}

variable "allowed_ingress_cidrs" {
  description = "Alias de compatibilidad para allowed_cidr_blocks, destinado a consumidores que nombran explícitamente las reglas de ingreso."
  type        = list(string)
  default     = ["10.0.0.0/16"]
  nullable    = false

  validation {
    condition = (
      length(var.allowed_ingress_cidrs) > 0 &&
      length(distinct(var.allowed_ingress_cidrs)) == length(var.allowed_ingress_cidrs) &&
      alltrue([for cidr in var.allowed_ingress_cidrs : can(cidrnetmask(cidr))])
    )
    error_message = "allowed_ingress_cidrs debe contener CIDR IPv4 válidos y sin duplicados."
  }
}

variable "application_port" {
  description = "Puerto TCP en el que el servicio de notificaciones recibe tráfico desde el balanceador interno."
  type        = number
  default     = 8080
  nullable    = false

  validation {
    condition     = var.application_port == floor(var.application_port) && var.application_port >= 1 && var.application_port <= 65535
    error_message = "application_port debe ser un puerto TCP entero entre 1 y 65535."
  }
}

variable "app_port" {
  description = "Alias de compatibilidad para application_port. Mantiene el mismo contrato de validación para las reglas de ingreso y egreso."
  type        = number
  default     = 8080
  nullable    = false

  validation {
    condition     = var.app_port == floor(var.app_port) && var.app_port >= 1 && var.app_port <= 65535
    error_message = "app_port debe ser un puerto TCP entero entre 1 y 65535."
  }
}

variable "vpc_id" {
  description = "Identificador opcional de una VPC preexistente para pruebas aisladas de contrato. Cuando es null, el módulo conserva la topología creada por sus propios recursos."
  type        = string
  default     = null

  validation {
    condition     = var.vpc_id == null ? true : can(regex("^vpc-[0-9a-zA-Z]+$", var.vpc_id))
    error_message = "vpc_id debe ser null o un identificador con formato vpc- seguido de caracteres alfanuméricos."
  }
}

variable "private_subnet_ids" {
  description = "Identificadores opcionales de subredes privadas para pruebas aisladas. Una lista vacía indica que se deben utilizar las subredes administradas por el módulo."
  type        = list(string)
  default     = []
  nullable    = false

  validation {
    condition     = alltrue([for subnet_id in var.private_subnet_ids : can(regex("^subnet-[0-9a-zA-Z]+$", subnet_id))])
    error_message = "Cada elemento de private_subnet_ids debe tener formato subnet- seguido de caracteres alfanuméricos."
  }
}

variable "common_tags" {
  description = "Etiquetas comunes propagadas a VPC, subredes y grupos de seguridad. No deben incluir secretos ni datos personales."
  type        = map(string)
  default     = {}
  nullable    = false

  validation {
    condition = alltrue([
      for key, value in var.common_tags :
      length(trimspace(key)) > 0 && length(key) <= 128 && length(value) <= 256
    ])
    error_message = "common_tags debe tener claves no vacías de hasta 128 caracteres y valores de hasta 256 caracteres."
  }
}

variable "tags" {
  description = "Alias de compatibilidad para common_tags en composiciones que utilizan la convención de entrada tags."
  type        = map(string)
  default     = {}
  nullable    = false

  validation {
    condition = alltrue([
      for key, value in var.tags :
      length(trimspace(key)) > 0 && length(key) <= 128 && length(value) <= 256
    ])
    error_message = "tags debe tener claves no vacías de hasta 128 caracteres y valores de hasta 256 caracteres."
  }
}