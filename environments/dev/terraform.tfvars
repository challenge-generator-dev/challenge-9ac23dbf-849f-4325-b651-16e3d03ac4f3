# Entorno de desarrollo: dos zonas, red privada y capacidad contenida.
# El ARN de ACM es un identificador de ejemplo, no una credencial; debe sustituirse antes de un despliegue real.

environment            = "dev"
service_name           = "notifications"
name_prefix            = "ntf-dev"
min_availability_zones = 2

availability_zones = [
  "us-east-1a",
  "us-east-1b"
]

vpc_cidr = "10.10.0.0/16"

private_subnet_cidrs = [
  "10.10.1.0/24",
  "10.10.2.0/24"
]

allowed_https_cidrs = ["10.0.0.0/8"]
application_port    = 8080
log_retention_days  = 30

instance_type  = "t3.micro"
instance_count = 2

health_check_path                = "/health"
health_check_interval            = 30
health_check_timeout             = 5
health_check_healthy_threshold   = 2
health_check_unhealthy_threshold = 2
health_check_matcher             = "200"

certificate_arn = "arn:aws:acm:us-east-1:111122223333:certificate/11111111-2222-3333-4444-555555555555"
tls_policy      = "ELBSecurityPolicy-TLS13-1-2-2021-06"

common_tags = {
  CostCenter         = "cc-1100"
  DataClassification = "internal"
  Environment        = "dev"
  ManagedBy          = "Terraform"
  Owner              = "platform-team"
  Service            = "notifications"
}