# Salidas del modulo compute.
#
# Este modulo publica las instancias del servicio y el balanceador interno.
# El target group, los attachments y el listener HTTPS se gobiernan en el
# modulo network, junto a la topologia de red, y sus ARN se publican desde
# modules/network/outputs.tf. El modulo raiz compone ambas salidas para
# entregar un contrato unico de computo sin introducir dependencias circulares.

output "instances" {
  description = "Mapa completo de instancias EC2 del servicio de notificaciones, indexado por la clave estable de cada destino."
  value       = aws_instance.notifications
}

output "instance_ids" {
  description = "Identificadores de las instancias por clave. El modulo raiz lo entrega al modulo network para registrar cada destino en el target group."
  value = {
    for instance_key, instance in aws_instance.notifications : instance_key => instance.id
  }
}

output "instance_private_ips" {
  description = "Direcciones IP privadas de las instancias por clave. Se exponen para diagnostico y para integraciones internas que no deben usar direcciones publicas."
  value = {
    for instance_key, instance in aws_instance.notifications : instance_key => instance.private_ip
  }
}

output "load_balancer_dns_name" {
  description = "Nombre DNS del balanceador interno. Los consumidores del servicio de notificaciones apuntan a este nombre dentro de la red autorizada."
  value       = aws_lb.notifications.dns_name
}

output "load_balancer_arn" {
  description = "ARN del balanceador interno. El modulo network lo utiliza para asociar el listener HTTPS al balanceador correcto."
  value       = aws_lb.notifications.arn
}

output "load_balancer_zone_id" {
  description = "Zona hospedada del balanceador interno, util para integraciones DNS privadas sin exponer el servicio a Internet."
  value       = aws_lb.notifications.zone_id
}

output "target_group_arn" {
  description = "ARN del target group asociado al balanceador. El recurso se aprovisiona en el modulo network; el modulo raiz publica su ARN desde dicha salida para conservar un contrato unico de computo."
  value       = null
}

output "https_listener_arn" {
  description = "ARN del listener HTTPS que termina TLS. El recurso se aprovisiona en el modulo network; el modulo raiz publica su ARN desde dicha salida junto con la politica TLS aplicada."
  value       = null
}