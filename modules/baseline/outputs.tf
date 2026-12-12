output "availability_zone_names" {
  description = "Nombres de las zonas de disponibilidad descubiertas en la región. El módulo network los consume para distribuir las subredes privadas."
  value = null # TODO(reto): data.aws_availability_zones.available.names
}

output "availability_zone_ids" {
  description = "Identificadores estables de las zonas de disponibilidad. Permiten correlacionar capacidad entre cuentas sin depender únicamente del nombre de la zona."
  value = null # TODO(reto): data.aws_availability_zones.available.zone_ids
}

output "availability_zone_count" {
  description = "Cantidad de zonas descubiertas que pueden ser utilizadas por los módulos de red y cómputo."
  value = null # TODO(reto): length(data.aws_availability_zones.available.names)
}

output "log_group_name" {
  description = "Nombre del log group centralizado del servicio de notificaciones, consumido por el módulo de cómputo para configurar el agente de logs."
  value = null # TODO(reto): aws_cloudwatch_log_group.notifications.name
}

output "log_group_arn" {
  description = "ARN del log group centralizado. Facilita la definición de permisos IAM de escritura con alcance mínimo."
  value = null # TODO(reto): aws_cloudwatch_log_group.notifications.arn
}

output "environment" {
  description = "Entorno efectivo del baseline, reenviado para mantener consistencia en los módulos compuestos."
  value       = var.environment
}

output "common_tags" {
  description = "Conjunto consolidado de etiquetas comunes que los módulos hijos pueden propagar a sus recursos."
  value = merge(
    {
      Environment = var.environment
      Service     = var.service_name
      ManagedBy   = "Terraform"
    },
    var.common_tags,
    var.tags
  )
}