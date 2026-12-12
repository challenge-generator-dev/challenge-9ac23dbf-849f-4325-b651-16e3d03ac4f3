variable "environment" {
  description = "Entorno del cómputo del servicio de notificaciones. Se utiliza para nombrar y etiquetar instancias, volúmenes y balanceador."
  type        = string
  default     = "dev"
  nullable    = false

  validation {
    condition     = contains(["dev", "test", "qa", "staging", "prod"], var.environment)
    error_message = "environment debe ser uno de: dev, test, qa, staging o prod."
  }
}

variable "service_name" {
  description = "Nombre lógico del servicio que se ejecuta en las instancias. Forma parte de las etiquetas y de la trazabilidad del cómputo."
  type        = string
  default     = "notifications"
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{1,38}[a-z0-9]$", var.service_name))
    error_message = "service_name debe comenzar con letra, usar minúsculas, números o guiones, y tener entre 3 y 40 caracteres."
  }
}

variable "name_prefix" {
  description = "Prefijo corto para nombrar instancias, volúmenes y balanceador sin colisiones entre despliegues del mismo entorno."
  type        = string
  default     = "notifications"
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{1,28}[a-z0-9]$", var.name_prefix))
    error_message = "name_prefix debe ser un identificador corto en minúsculas, sin espacios ni caracteres especiales."
  }
}

variable "common_tags" {
  description = "Etiquetas comunes propagadas desde el baseline. Se aplican a instancias, volúmenes y balanceador y no deben contener secretos."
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
  description = "Alias de compatibilidad para common_tags en composiciones que estandarizan la entrada tags."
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

variable "vpc_id" {
  description = "Identificador de la VPC del servicio. Admite un valor controlado en pruebas aisladas de contrato."
  type        = string
  default     = null
  nullable    = true

  validation {
    condition     = var.vpc_id == null ? true : can(regex("^vpc-[0-9a-zA-Z]+$", var.vpc_id))
    error_message = "vpc_id debe ser null o un identificador con formato vpc- seguido de caracteres alfanuméricos."
  }
}

variable "private_subnet_ids" {
  description = "Subredes privadas donde se despliega una instancia EC2 por subred. En pruebas se admiten identificadores controlados; en el despliegue real provienen del módulo network."
  type        = list(string)
  default     = ["subnet-00000000000000001", "subnet-00000000000000002"]
  nullable    = false

  validation {
    condition = (
      length(var.private_subnet_ids) >= 2 &&
      length(var.private_subnet_ids) <= 6 &&
      length(distinct(var.private_subnet_ids)) == length(var.private_subnet_ids) &&
      alltrue([for subnet_id in var.private_subnet_ids : can(regex("^subnet-[0-9a-zA-Z]+$", subnet_id))])
    )
    error_message = "private_subnet_ids debe contener entre 2 y 6 identificadores subnet- únicos y válidos, uno por zona."
  }
}

variable "load_balancer_subnet_ids" {
  description = "Subredes opcionales del balanceador interno. Si se omite, se reutilizan las subredes privadas del cómputo."
  type        = list(string)
  default     = []
  nullable    = false

  validation {
    condition = (
      length(var.load_balancer_subnet_ids) == 0 ||
      (
        length(var.load_balancer_subnet_ids) >= 2 &&
        length(var.load_balancer_subnet_ids) <= 6 &&
        length(distinct(var.load_balancer_subnet_ids)) == length(var.load_balancer_subnet_ids) &&
        alltrue([for subnet_id in var.load_balancer_subnet_ids : can(regex("^subnet-[0-9a-zA-Z]+$", subnet_id))])
      )
    )
    error_message = "load_balancer_subnet_ids debe estar vacío o contener entre 2 y 6 identificadores subnet- únicos y válidos."
  }
}

variable "service_security_group_id" {
  description = "Grupo de seguridad del servicio creado por el módulo network. Se asocia a las instancias para que solo reciban tráfico desde el balanceador."
  type        = string
  default     = null
  nullable    = true

  validation {
    condition     = var.service_security_group_id == null ? true : can(regex("^sg-[0-9a-zA-Z]+$", var.service_security_group_id))
    error_message = "service_security_group_id debe ser null o un identificador con formato sg- seguido de caracteres alfanuméricos."
  }
}

variable "load_balancer_security_group_id" {
  description = "Grupo de seguridad exclusivo del balanceador interno, consumido desde el módulo network. En pruebas admite un identificador controlado."
  type        = string
  default     = null
  nullable    = true

  validation {
    condition     = var.load_balancer_security_group_id == null ? true : can(regex("^sg-[0-9a-zA-Z]+$", var.load_balancer_security_group_id))
    error_message = "load_balancer_security_group_id debe ser null o un identificador con formato sg- seguido de caracteres alfanuméricos."
  }
}

variable "instance_type" {
  description = "Tipo de instancia EC2 permitido para el servicio. La lista acota el costo y garantiza compatibilidad con cifrado y EBS optimizado."
  type        = string
  default     = "t3.micro"
  nullable    = false

  validation {
    condition = contains(
      ["t3.nano", "t3.micro", "t3.small", "t3.medium", "t3.large", "t3.xlarge", "m6i.large", "m6i.xlarge", "c6i.large", "r6i.large"],
      var.instance_type
    )
    error_message = "instance_type debe ser uno de los tipos permitidos: t3.nano, t3.micro, t3.small, t3.medium, t3.large, t3.xlarge, m6i.large, m6i.xlarge, c6i.large o r6i.large."
  }
}

variable "ami_id" {
  description = "AMI opcional para las instancias. Cuando es null se resuelve la última AMI pública de Amazon Linux 2023; en pruebas admite un identificador controlado."
  type        = string
  default     = null
  nullable    = true

  validation {
    condition     = var.ami_id == null ? true : can(regex("^ami-[0-9a-zA-Z]+$", var.ami_id))
    error_message = "ami_id debe ser null o un identificador con formato ami- seguido de caracteres alfanuméricos."
  }
}

variable "root_volume_size" {
  description = "Tamaño en GiB del volumen raíz cifrado de cada instancia del servicio de notificaciones."
  type        = number
  default     = 20
  nullable    = false

  validation {
    condition     = var.root_volume_size == floor(var.root_volume_size) && var.root_volume_size >= 8 && var.root_volume_size <= 200
    error_message = "root_volume_size debe ser un entero entre 8 y 200 GiB."
  }
}

variable "root_volume_type" {
  description = "Tipo de volumen EBS raíz. Se limita a generaciones con cifrado soportado."
  type        = string
  default     = "gp3"
  nullable    = false

  validation {
    condition     = contains(["gp2", "gp3"], var.root_volume_type)
    error_message = "root_volume_type debe ser gp2 o gp3."
  }
}

variable "ebs_kms_key_id" {
  description = "Clave KMS opcional para cifrar los volúmenes. Si es null se utiliza la clave administrada por AWS para EBS."
  type        = string
  default     = null
  nullable    = true

  validation {
    condition     = var.ebs_kms_key_id == null ? true : can(regex("^arn:[a-z0-9-]+:kms:[a-z0-9-]+:[0-9]{12}:key/[A-Za-z0-9-]+$", var.ebs_kms_key_id))
    error_message = "ebs_kms_key_id debe ser null o un ARN válido de una clave KMS."
  }
}

variable "detailed_monitoring" {
  description = "Habilita el monitoreo detallado de CloudWatch para las instancias del servicio."
  type        = bool
  default     = true
  nullable    = false
}

variable "ebs_optimized" {
  description = "Habilita la optimización de EBS para separar el ancho de banda de los volúmenes del cómputo general."
  type        = bool
  default     = true
  nullable    = false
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
  description = "Alias de compatibilidad para application_port, mantenido para composiciones que usan el nombre corto del puerto."
  type        = number
  default     = 8080
  nullable    = false

  validation {
    condition     = var.app_port == floor(var.app_port) && var.app_port >= 1 && var.app_port <= 65535
    error_message = "app_port debe ser un puerto TCP entero entre 1 y 65535."
  }
}

variable "health_check_path" {
  description = "Ruta HTTP que el balanceador consulta para determinar la salud del servicio de notificaciones."
  type        = string
  default     = "/health"
  nullable    = false

  validation {
    condition     = length(var.health_check_path) <= 1024 && can(regex("^/[A-Za-z0-9._~/-]*$", var.health_check_path))
    error_message = "health_check_path debe comenzar con / y contener solo caracteres válidos de una ruta HTTP."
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
  description = "Tiempo máximo en segundos que el balanceador espera una respuesta del health check."
  type        = number
  default     = 5
  nullable    = false

  validation {
    condition     = var.health_check_timeout == floor(var.health_check_timeout) && var.health_check_timeout >= 2 && var.health_check_timeout <= 120
    error_message = "health_check_timeout debe ser un entero entre 2 y 120 segundos."
  }

  validation {
    condition     = var.health_check_timeout <= var.health_check_interval
    error_message = "health_check_timeout no puede ser mayor que health_check_interval."
  }
}

variable "health_check_healthy_threshold" {
  description = "Cantidad de respuestas exitosas consecutivas necesarias para marcar un destino como saludable."
  type        = number
  default     = 2
  nullable    = false

  validation {
    condition     = var.health_check_healthy_threshold == floor(var.health_check_healthy_threshold) && var.health_check_healthy_threshold >= 2 && var.health_check_healthy_threshold <= 10
    error_message = "health_check_healthy_threshold debe ser un entero entre 2 y 10."
  }
}

variable "health_check_unhealthy_threshold" {
  description = "Cantidad de fallos consecutivos necesarios para retirar un destino del balanceo."
  type        = number
  default     = 2
  nullable    = false

  validation {
    condition     = var.health_check_unhealthy_threshold == floor(var.health_check_unhealthy_threshold) && var.health_check_unhealthy_threshold >= 2 && var.health_check_unhealthy_threshold <= 10
    error_message = "health_check_unhealthy_threshold debe ser un entero entre 2 y 10."
  }
}

variable "health_check_matcher" {
  description = "Código o rango de códigos HTTP que el target group considera una respuesta saludable."
  type        = string
  default     = "200"
  nullable    = false

  validation {
    condition     = can(regex("^[0-9]{3}(-[0-9]{3})?(,[0-9]{3}(-[0-9]{3})?)*$", var.health_check_matcher))
    error_message = "health_check_matcher debe ser un código HTTP o una lista separada por comas, por ejemplo 200 o 200-299."
  }
}

variable "instance_ids" {
  description = "Mapa opcional de instancias que deben registrarse en el target group. La clave conserva correspondencia uno a uno con cada attachment."
  type        = map(string)
  default     = null
  nullable    = true

  validation {
    condition = var.instance_ids == null || (
      length(var.instance_ids) > 0 &&
      alltrue([for key, instance_id in var.instance_ids : length(trimspace(key)) > 0 && can(regex("^i-[0-9a-zA-Z]+$", instance_id))])
    )
    error_message = "instance_ids debe ser null o un mapa no vacío con claves válidas e identificadores de instancia con formato i-."
  }
}

variable "target_group_arn" {
  description = "ARN opcional del target group del servicio. Permite conectar el cómputo con el registro de destinos sin incrustar identificadores."
  type        = string
  default     = null
  nullable    = true

  validation {
    condition     = var.target_group_arn == null ? true : can(regex("^arn:[a-z0-9-]+:elasticloadbalancing:[a-z0-9-]+:[0-9]{12}:targetgroup/.+$", var.target_group_arn))
    error_message = "target_group_arn debe ser null o un ARN válido de target group de Elastic Load Balancing."
  }
}

variable "load_balancer_arn" {
  description = "ARN opcional del balanceador interno. Se utiliza para asociar la terminación TLS sin exponer identificadores en el código."
  type        = string
  default     = null
  nullable    = true

  validation {
    condition     = var.load_balancer_arn == null ? true : can(regex("^arn:[a-z0-9-]+:elasticloadbalancing:[a-z0-9-]+:[0-9]{12}:loadbalancer/.+$", var.load_balancer_arn))
    error_message = "load_balancer_arn debe ser null o un ARN válido de load balancer de Elastic Load Balancing."
  }
}

variable "certificate_arn" {
  description = "ARN del certificado ACM que se presenta en el listener HTTPS. En pruebas admite un identificador controlado."
  type        = string
  default     = null
  nullable    = true

  validation {
    condition     = var.certificate_arn == null ? true : can(regex("^arn:[a-z0-9-]+:acm:[a-z0-9-]+:[0-9]{12}:certificate/[A-Za-z0-9-]+$", var.certificate_arn))
    error_message = "certificate_arn debe ser null o un ARN válido de un certificado de AWS Certificate Manager."
  }
}

variable "tls_policy" {
  description = "Política TLS aprobada para el listener HTTPS. Solo se permiten políticas modernas con TLS 1.2 o superior."
  type        = string
  default     = "ELBSecurityPolicy-TLS13-1-2-2021-06"
  nullable    = false

  validation {
    condition = contains(
      [
        "ELBSecurityPolicy-TLS13-1-2-2021-06",
        "ELBSecurityPolicy-TLS13-1-2-Res-2021-06",
        "ELBSecurityPolicy-TLS13-1-2-Ext1-2021-06",
        "ELBSecurityPolicy-TLS13-1-2-Ext2-2021-06",
        "ELBSecurityPolicy-TLS13-1-3-2021-06",
        "ELBSecurityPolicy-FS-1-2-Res-2020-10",
        "ELBSecurityPolicy-FS-1-2-2019-08"
      ],
      var.tls_policy
    )
    error_message = "tls_policy debe ser una política aprobada de Elastic Load Balancing con TLS 1.2 o superior."
  }
}

variable "listener_port" {
  description = "Puerto del listener HTTPS del balanceador interno. El servicio solo se expone mediante TLS."
  type        = number
  default     = 443
  nullable    = false

  validation {
    condition     = var.listener_port == floor(var.listener_port) && var.listener_port >= 1 && var.listener_port <= 65535
    error_message = "listener_port debe ser un puerto TCP entero entre 1 y 65535."
  }
}