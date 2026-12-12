output "availability_zone_names" {
  description = "Zonas de disponibilidad utilizadas para distribuir la red privada del servicio de notificaciones."
  value       = module.baseline.availability_zone_names
}

output "availability_zone_ids" {
  description = "Identificadores estables de las zonas de disponibilidad usadas por el despliegue."
  value       = module.baseline.availability_zone_ids
}

output "log_group_name" {
  description = "Nombre del log group centralizado para los registros del servicio."
  value       = module.baseline.log_group_name
}

output "log_group_arn" {
  description = "ARN del log group centralizado, útil para acotar permisos de escritura de registros."
  value       = module.baseline.log_group_arn
}

output "vpc_id" {
  description = "Identificador de la VPC que contiene el servicio de notificaciones."
  value       = module.network.vpc_id
}

output "private_subnet_ids" {
  description = "Identificadores de las subredes privadas donde se ubican el balanceador interno y las instancias."
  value       = module.network.private_subnet_ids
}

output "load_balancer_security_group_id" {
  description = "Identificador del grupo de seguridad que controla el acceso HTTPS al balanceador interno."
  value       = module.network.load_balancer_security_group_id
}

output "service_security_group_id" {
  description = "Identificador del grupo de seguridad asignado a las instancias del servicio."
  value       = module.network.service_security_group_id
}

output "instances" {
  description = "Detalle de las instancias EC2 aprovisionadas para el servicio de notificaciones."
  value       = module.compute.instances
}

output "instance_ids" {
  description = "Mapa de identificadores de las instancias registradas como destinos del balanceador."
  value       = module.compute.instance_ids
}

output "instance_private_ips" {
  description = "Direcciones IP privadas de las instancias del servicio; no se exponen direcciones públicas."
  value       = module.compute.instance_private_ips
}

output "load_balancer_dns_name" {
  description = "Nombre DNS interno del balanceador que recibe las solicitudes del servicio."
  value       = module.compute.load_balancer_dns_name
}

output "load_balancer_arn" {
  description = "ARN del balanceador interno asociado al servicio de notificaciones."
  value       = module.compute.load_balancer_arn
}

output "load_balancer_zone_id" {
  description = "Zona hospedada del balanceador para integraciones DNS internas."
  value       = module.compute.load_balancer_zone_id
}

output "target_group_arn" {
  description = "ARN del target group que agrupa los destinos del servicio."
  value       = module.compute.target_group_arn
}

output "https_listener_arn" {
  description = "ARN del listener HTTPS cuando se ha suministrado un certificado ACM válido."
  value       = module.compute.https_listener_arn
}

output "notifications_service_endpoint" {
  description = "Endpoint HTTPS base que los consumidores internos utilizan para invocar el servicio."
  value       = format("https://%s", module.compute.load_balancer_dns_name)
}

output "notifications_health_check_endpoint" {
  description = "Endpoint HTTPS configurado para verificar la disponibilidad del servicio."
  value       = format("https://%s%s", module.compute.load_balancer_dns_name, var.health_check_path)
}