# Entorno de produccion: tres zonas, CIDR independiente, mayor retencion y capacidad distribuida.
# El ARN de ACM es un identificador de ejemplo, no una credencial; debe sustituirse antes de un despliegue real.

environment            = "prod"
service_name           = "notifications"
name_prefix            = "ntf-prod"
min_availability_zones = 3

availability_zones = [
  "us-east-1a",
  "us-east-1b",
  "us-east-1c"
]

vpc_cidr = "10.30.0.0/16"

private_subnet_cidrs = [
  "10.30.1.0/24",
  "10.30.2.0/24",
  "10.30.3.0/24"
]

allowed_https_cidrs = ["10.0.0.0/8"]
application_port    = 8080
log_retention_days  = 90

instance_type  = "m6i.large"
instance_count = 3

health_check_path                = "/health"
health_check_interval            = 15
health_check_timeout             = 5
health_check_healthy_threshold   = 2
health_check_unhealthy_threshold = 3
health_check_matcher             = "200"

certificate_arn = "arn:aws:acm:us-east-1:444455556666:certificate/aaaaaaaa-bbbb-cccc-dddd-eeeeeeeeeeee"
tls_policy      = "ELBSecurityPolicy-TLS13-1-2-2021-06"

common_tags = {
  CostCenter         = "cc-2200"
  DataClassification = "confidential"
  Environment        = "prod"
  ManagedBy          = "Terraform"
  Owner              = "platform-team"
  Service            = "notifications"
  SupportTier        = "critical"
}