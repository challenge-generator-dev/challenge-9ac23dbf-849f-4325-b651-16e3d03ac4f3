output "vpc_id" {
  description = "Identificador de la VPC del servicio de notificaciones. El módulo compute lo consume para asociar el balanceador interno y los recursos de aplicación a la red aprovisionada."
  value = null # TODO(reto): aws_vpc.notifications.id
}

output "private_subnet_ids" {
  description = "Identificadores de las subredes privadas en el orden de la topología configurada. Permite distribuir las instancias y el balanceador entre zonas sin asignar direcciones IP públicas."
  value = null # TODO(reto): [for subnet_key, subnet in aws_subnet.private : subnet.id]
}

output "load_balancer_security_group_id" {
  description = "Identificador del grupo de seguridad exclusivo del balanceador interno. El módulo compute lo utiliza para conservar la terminación HTTPS y restringir el origen del tráfico."
  value = null # TODO(reto): aws_security_group.load_balancer.id
}

output "service_security_group_id" {
  description = "Identificador del grupo de seguridad de las instancias del servicio. Debe asociarse a las interfaces de red para admitir únicamente el tráfico originado en el balanceador."
  value = null # TODO(reto): aws_security_group.service.id
}