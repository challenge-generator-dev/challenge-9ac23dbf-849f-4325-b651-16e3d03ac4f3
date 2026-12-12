# Expone únicamente HTTPS desde redes autorizadas y limita la salida al puerto de aplicación.
variable "allowed_https_cidrs" {
  description = "Bloques CIDR IPv4 privados autorizados para acceder al balanceador por HTTPS. No se permite la apertura pública 0.0.0.0/0."
  type        = list(string)
  default     = ["10.0.0.0/8"]
  nullable    = false

  validation {
    condition = (
      length(var.allowed_https_cidrs) > 0 &&
      length(distinct(var.allowed_https_cidrs)) == length(var.allowed_https_cidrs) &&
      alltrue([
        for cidr in var.allowed_https_cidrs :
        can(cidrnetmask(cidr)) && !contains(["0.0.0.0/0", "::/0"], cidr)
      ])
    )
    error_message = "allowed_https_cidrs debe contener CIDR IPv4 válidos, únicos y sin exposición pública 0.0.0.0/0."
  }
}

# TODO(reto): implementa este bloque
# resource "aws_security_group" "load_balancer" {
# }