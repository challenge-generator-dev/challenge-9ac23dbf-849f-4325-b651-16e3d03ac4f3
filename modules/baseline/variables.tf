variable "environment" {
  description = "Entorno donde se aprovisiona el servicio de notificaciones. Se utiliza para nombrar recursos, aplicar etiquetas y seleccionar la retención de logs."
  type        = string
  default     = "dev"
  nullable    = false

  validation {
    condition     = contains(["dev", "test", "qa", "staging", "prod"], var.environment)
    error_message = "environment debe ser uno de: dev, test, qa, staging o prod."
  }
}

variable "service_name" {
  description = "Nombre lógico del servicio. Forma parte de los nombres y etiquetas de los recursos compartidos del baseline."
  type        = string
  default     = "notifications"
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{1,38}[a-z0-9]$", var.service_name))
    error_message = "service_name debe comenzar con una letra, usar solo minúsculas, números o guiones, y tener entre 3 y 40 caracteres."
  }
}

variable "name_prefix" {
  description = "Prefijo corto para los recursos del baseline. Permite aislar despliegues sin modificar los nombres de los recursos."
  type        = string
  default     = "notifications"
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{1,28}[a-z0-9]$", var.name_prefix))
    error_message = "name_prefix debe ser un identificador DNS corto, en minúsculas y sin espacios."
  }
}

variable "min_availability_zones" {
  description = "Cantidad mínima de zonas de disponibilidad que deben estar disponibles para desplegar una topología privada con alta disponibilidad."
  type        = number
  default     = 2
  nullable    = false

  validation {
    condition     = var.min_availability_zones == floor(var.min_availability_zones) && var.min_availability_zones >= 2 && var.min_availability_zones <= 6
    error_message = "min_availability_zones debe ser un número entero entre 2 y 6."
  }
}

variable "log_retention_days" {
  description = "Días de retención del log group de notificaciones. El valor debe ser uno de los periodos admitidos por Amazon CloudWatch Logs."
  type        = number
  default     = 30
  nullable    = false

  validation {
    condition = contains(
      [0, 1, 3, 5, 7, 14, 30, 60, 90, 120, 150, 180, 365, 400, 545, 731, 1827, 2192, 2557, 2922, 3288, 3653],
      var.log_retention_days
    )
    error_message = "log_retention_days debe ser un periodo de retención válido de CloudWatch Logs; use 0 para retención indefinida."
  }
}

variable "log_retention_in_days" {
  description = "Alias de compatibilidad para log_retention_days. Permite que los consumidores expresen el nombre del atributo de CloudWatch sin duplicar la configuración del entorno."
  type        = number
  default     = 30
  nullable    = false

  validation {
    condition = contains(
      [0, 1, 3, 5, 7, 14, 30, 60, 90, 120, 150, 180, 365, 400, 545, 731, 1827, 2192, 2557, 2922, 3288, 3653],
      var.log_retention_in_days
    )
    error_message = "log_retention_in_days debe ser un periodo de retención válido de CloudWatch Logs."
  }
}

variable "common_tags" {
  description = "Etiquetas comunes que se propagan a los recursos del baseline. No deben contener secretos ni información sensible."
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
  description = "Alias de compatibilidad para common_tags, útil al componer el módulo desde catálogos que estandarizan la entrada tags."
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