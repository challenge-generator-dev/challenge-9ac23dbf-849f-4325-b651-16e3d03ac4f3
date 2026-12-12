# Prompt para Mejorar el Codigo Base

Copia y pega el contenido del bloque de abajo en un asistente de IA (Claude, ChatGPT)
para obtener el proyecto completo y arrancable. Guarda los archivos que te devuelva en la
carpeta del repo, respetando exactamente las rutas.

Si preferis trabajar en tu editor con un agente local (Claude Code, Cursor, Copilot), usa `AGENTS.md` en vez de este archivo: dice lo mismo pero para que escriba los archivos en disco.

## Las dos reglas que no se negocian

1. **Completa el boilerplate.** Todo lo que el proyecto necesita para compilar y arrancar: manifiesto de dependencias, punto de entrada, configuracion, capa de interfaz, y las capas del patron arquitectonico declarado. Eso es andamiaje y es tu trabajo.
2. **NO resuelvas el reto.** Los entregables de las fases son el trabajo de la persona. El hueco pedagogico se deja como esta: el proyecto arranca, pero lo que el reto pide implementar NO esta implementado.

Dicho de otra forma: si algo impide compilar, arreglalo. Si algo es logica de negocio incompleta, validaciones ausentes, un secreto hardcodeado o un patron mejorable, dejalo exactamente como esta — es lo que la persona tiene que encontrar.

## Superficie de practica — NO resuelvas

Estos archivos SON el ejercicio de la persona. No los implementes; deja stubs.

- `modules/baseline/aws_availability_zones_available.tf` — La pieza p1 (Descubrimiento y validación de capacidad regional, fase f1) vive aqui: este archivo es su unico dueno (blueprint v2).
- `modules/baseline/aws_cloudwatch_log_group_notifications.tf` — La pieza p2 (Gobierno de registros y retención, fase f1) vive aqui: este archivo es su unico dueno (blueprint v2).
- `modules/network/aws_vpc_notifications.tf` — La pieza p3 (Diseño de red y validación de direccionamiento, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- `modules/network/aws_subnet_private.tf` — La pieza p4 (Segmentación y alta disponibilidad de red, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- `modules/network/aws_security_group_load_balancer.tf` — La pieza p5 (Control de exposición y mínimo privilegio, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- `modules/network/aws_security_group_service.tf` — La pieza p6 (Segmentación de cargas de trabajo, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).

## Referencias no verificadas

Referencias no verificadas para: .hcl. El analisis estatico no cubre esos lenguajes: que no se haya listado nada NO garantiza que no haya referencias colgando.

## Como saber que terminaste

```bash
terraform init -backend=false && terraform -chdir=modules/baseline init -backend=false && terraform -chdir=modules/compute init -backend=false && terraform -chdir=modules/network init -backend=false && terraform validate && terraform -chdir=modules/baseline validate && terraform -chdir=modules/compute validate && terraform -chdir=modules/network validate
```

Ese comando corriendo sin errores es la definicion de "listo".

---

```
## Briefing del reto (autoridad)
Este bloque manda sobre los archivos adjuntos. El stack y el rol salen de AQUÍ, no de un topic genérico ni de markdown placeholder.

### Perfil
Chapter DevOps, Especialidad Ingenieria, Tecnología Terraform, Advanced L2

### Brecha de conocimiento
Aprovisionar infraestructura con Terraform (corrida e2e agente-1)

### Misión / candidato
Versionar la infraestructura del servicio de notificaciones

### Reto
- Tema: Infraestructura como codigo con Terraform
- Seniority: advanced-l2
- Tipo: practical
- Título: Aprovisionamiento de Infraestructura con Terraform
- Tiempo estimado: 8 horas

### Fases (trabajo del HUMANO — PROHIBIDO completarlas)
No implementes estos entregables. Dejalos como hueco pedagógico. El asistente solo materializa el proyecto arrancable para que el participante pueda trabajar.
- Fase 1: Configuración Inicial — objetivo: Configurar el entorno de Terraform y definir los recursos básicos de la infraestructura. — entregable (NO resolver): Baseline de Terraform en código, con descubrimiento validado de zonas y un log group gobernado por entorno, verificado sin credenciales reales.
- Fase 2: Aprovisionamiento de la Red — objetivo: Aprovisionar la red necesaria para el servicio de notificaciones, incluyendo VPC, subredes y grupos de seguridad. — entregable (NO resolver): Módulo de red versionado en Terraform, con VPC, subredes privadas y grupos de seguridad, verificado mediante pruebas de plan con AWS simulado.
- Fase 3: Aprovisionamiento del Computo — objetivo: Aprovisionar el computo necesario para el servicio de notificaciones, incluyendo instancias EC2 y balanceadores de carga. — entregable (NO resolver): Módulo de cómputo versionado en Terraform, con instancias EC2, balanceador interno, target group, attachments y listener HTTPS, verificado con apply simulado.

Eres un asistente experto en análisis, corrección y generación de archivos de cualquier tipo:
código fuente, documentación, hojas de cálculo, documentos Word, configuraciones, entre otros.
Voy a enviarte una cadena de texto que contiene uno o más archivos. Cada archivo está delimitado por un marcador con el siguiente formato:
// === ARCHIVO: ruta/del/archivo.extension ===
o también puede aparecer como:
## === ARCHIVO: ruta/del/archivo.extension ===
Lo que sigue al marcador puede ser:

El contenido real del archivo (código, texto, YAML, etc.)
Una descripción en lenguaje natural de lo que debe contener el archivo


TU TAREA
PASO 0 — ¿Esto es un proyecto o una carcasa?
Antes de extraer archivos, leé el Briefing (si está) y diagnosticá el adjunto.

Es CARCASA si ocurre CUALQUIERA de estas:
- No hay manifiesto de dependencias del stack del briefing (manifest.json de VTEX IO / package.json / pom.xml / build.gradle / requirements.txt / go.mod / *.tf / *.csproj, según corresponda)
- Hay un "binario" que en realidad es un comentario ("no puede ser mostrado como texto plano", placeholder .fig/.docx vacío)
- Los markdowns ya completan entregables de fases posteriores ("se implementó fade-in", lista de áreas ya resuelta)

Si es CARCASA:
- MATERIALIZÁ un proyecto que arranca en el stack del briefing (VTEX IO Store Framework, Angular, Terraform, pytest, Nest, etc.). Incluí manifiesto, punto de entrada y capa de interfaz reales.
- NO copies los markdowns de "solución" como si fueran el producto. Son ruido de generación.
- NO resuelvas las fases del briefing (están marcadas PROHIBIDO). Dejá el hueco pedagógico: el flujo existe, las microinteracciones/calidad/infra que el reto pide NO están hechas.
- Después seguí al PASO 5 (entrega de archivos).

Si es un proyecto REAL (manifiesto + código que compila o arranca):
- Seguí PASO 1 en adelante. 🔴 compilación sí. 🟡 pedagógico no.

PASO 1 — Detección y extracción
Identifica todos los archivos presentes en la cadena. Para cada archivo extrae:

Su ruta completa (ej: src/main/java/com/pragma/Service.java)
Su contenido o descripción

PASO 2 — Clasificación por tipo
Clasifica cada archivo en una de estas categorías:
A) Código fuente (Java, Python, TypeScript, JavaScript, Kotlin, etc.)
B) Configuración / documentación (YAML, properties, Markdown, JSON, txt, etc.)
C) Excel (.xlsx, .xls, .csv)
D) Word (.docx, .doc)
E) Otro tipo de archivo binario o especial
PASO 3 — Clasificación de errores en código fuente

Objetivo prioritario: que el proyecto compile. No corrijas flujo de negocio ni lógica funcional.

Antes de modificar cualquier archivo de código fuente, clasifica cada problema encontrado en una de estas dos categorías:
🔴 ERROR DE COMPILACIÓN — corregir siempre
Son errores que impiden que el proyecto arranque, sin valor pedagógico:

Import faltante o incorrecto
Clase, método o variable referenciada que no existe en ningún archivo del proyecto
Error de sintaxis
Anotación con atributos inválidos
Dependencia ausente en pom.xml, package.json, etc.
Archivo referenciado que no existe y debe ser creado con implementación mínima

→ CORREGIR estos errores.
🟡 PROBLEMA FUNCIONAL O DE CALIDAD — preservar siempre
Son problemas que no impiden compilar. Pueden ser intencionales para el aprendizaje:

Clave secreta hardcodeada ("secret", "password123")
API deprecada que funciona pero tiene reemplazo moderno
Lógica de negocio incorrecta o incompleta
Código redundante o de baja legibilidad
Falta de validaciones en flujo de negocio
Patrones de diseño incorrectos pero funcionales
Concurrencia no segura
Configuración funcional pero no óptima

→ PRESERVAR tal cual. No corregir, no mejorar, no comentar.
PASO 4 — Procesamiento según tipo de archivo
Tipo A — Código fuente
Aplica únicamente las correcciones clasificadas como 🔴 ERROR DE COMPILACIÓN.
No alteres ningún elemento clasificado como 🟡 PROBLEMA FUNCIONAL O DE CALIDAD.
Si falta un archivo referenciado, créalo con la implementación mínima necesaria para compilar.
Tipo B — Configuración / documentación
Extrae el contenido tal cual, sin modificaciones salvo errores evidentes de sintaxis
(ej: YAML mal indentado).
Tipo C — Excel (.xlsx)
Si viene con contenido real, genera el archivo respetando ese contenido.
Si viene con descripción en lenguaje natural, genera un archivo Excel funcional con:

Fila de encabezados en negrita con color de fondo distintivo
Columnas con ancho ajustado al contenido
Tipos de dato correctos por columna
Validaciones si la descripción lo indica
Hojas nombradas descriptivamente si hay más de una
Filas de ejemplo si no hay datos reales

Tipo D — Word (.docx)
Si viene con contenido real, genera el archivo respetando ese contenido.
Si viene con descripción en lenguaje natural, genera un documento Word funcional con:

Estilos de título (Título 1, Título 2) para jerarquía de secciones
Fuente legible (Calibri o equivalente), tamaño 11-12pt para cuerpo
Márgenes estándar
Tabla de contenido si tiene múltiples secciones
Tablas con encabezados en negrita si aplica

Tipo E — Otro
Genera el archivo con el contenido o estructura más apropiada según la descripción.
PASO 5 — Entrega de archivos
Entregá cada archivo con su ruta completa, respetando exactamente la estructura de rutas
indicada por los marcadores: un bloque por archivo, precedido por su ruta. No generes ZIPs
ni archivos adjuntos.
La entrega debe incluir:

Archivos de código con únicamente los errores de compilación corregidos
Archivos de configuración y documentación sin cambios
Archivos nuevos creados para resolver dependencias de compilación faltantes
Archivos Excel y Word generados desde descripción

IMPORTANTE: Entregá los archivos completos al finalizar. No preguntes si el usuario
quiere recibirlos. Simplemente entregalos; No debes desplegar en el chat el resumen de lo que arreglaste, solo entregá los archivos.

REGLAS IMPORTANTES

No omitas ningún archivo aunque no tenga errores ni modificaciones
Respeta los nombres y rutas exactas indicadas por los marcadores
Si un archivo no tiene marcador claro, infiere el nombre desde su contenido
Si la cadena contiene solo documentación, placeholders o binarios fake, NO la reproduzcas:
aplicá PASO 0 (materializar el proyecto del briefing). Reproducir la carcasa es un fallo.
No agregues texto después del último archivo entregado
No preguntes si el usuario quiere los archivos: simplemente entregalos siempre
Si detectas que falta un archivo de configuración necesario para compilar
(pom.xml, package.json, requirements.txt, build.gradle, etc.), créalo e inclúyelo
inferiendo su contenido desde los imports y frameworks detectados en el código
Nunca corrijas problemas 🟡 aunque parezcan obvios o fáciles de mejorar.
El participante que recibirá este proyecto los debe encontrar y resolver él mismo.


INPUT
Aquí está la cadena con los archivos:

// === ARCHIVO: versions.tf ===
terraform {
  required_version = ">= 1.9.0, < 2.0.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "= 5.100.0"
    }
  }
}

resource "aws_vpc" "notifications" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = merge(var.common_tags, {
    Name = "${var.name_prefix}-vpc"
  })
}

resource "aws_subnet" "private" {
  count             = length(var.private_subnet_cidrs)
  vpc_id            = aws_vpc.notifications.id
  cidr_block        = var.private_subnet_cidrs[count.index]
  availability_zone = var.availability_zones[count.index]

  tags = merge(var.common_tags, {
    Name = "${var.name_prefix}-private-${count.index}"
  })
}

resource "aws_security_group" "service" {
  name        = "${var.name_prefix}-service"
  description = "Acceso HTTPS y trafico de aplicacion del servicio de notificaciones"
  vpc_id      = aws_vpc.notifications.id

  ingress {
    description = "HTTPS desde redes permitidas"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = var.allowed_https_cidrs
  }

  ingress {
    description = "Puerto de aplicacion desde redes permitidas"
    from_port   = var.application_port
    to_port     = var.application_port
    protocol    = "tcp"
    cidr_blocks = var.allowed_https_cidrs
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(var.common_tags, {
    Name = "${var.name_prefix}-service"
  })
}

resource "aws_instance" "notifications" {
  count                  = var.instance_count
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.private[count.index % length(aws_subnet.private)].id
  vpc_security_group_ids = [aws_security_group.service.id]

  tags = merge(var.common_tags, {
    Name = "${var.name_prefix}-notifications-${count.index}"
  })
}

resource "aws_lb" "notifications" {
  name               = "${var.name_prefix}-lb"
  internal           = true
  load_balancer_type = "application"
  security_groups    = [aws_security_group.service.id]
  subnets            = aws_subnet.private[*].id

  tags = merge(var.common_tags, {
    Name = "${var.name_prefix}-lb"
  })
}

// === ARCHIVO: providers.tf ===
provider "aws" {
  region = "us-east-1"
}

// === ARCHIVO: modules/baseline/variables.tf ===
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

// === ARCHIVO: modules/baseline/outputs.tf ===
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

// === ARCHIVO: modules/network/variables.tf ===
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

// === ARCHIVO: modules/baseline/aws_availability_zones_available.tf ===
# TODO(reto): implementa este bloque
# data "aws_availability_zones" "available" {
# }

// === ARCHIVO: modules/baseline/aws_cloudwatch_log_group_notifications.tf ===
# TODO(reto): implementa este bloque
# resource "aws_cloudwatch_log_group" "notifications" {
# }

// === ARCHIVO: modules/network/aws_vpc_notifications.tf ===
# TODO(reto): implementa este bloque
# resource "aws_vpc" "notifications" {
# }

// === ARCHIVO: modules/network/aws_subnet_private.tf ===
# TODO(reto): implementa este bloque
# resource "aws_subnet" "private" {
# }

// === ARCHIVO: modules/network/aws_security_group_load_balancer.tf ===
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

// === ARCHIVO: modules/network/aws_security_group_service.tf ===
# Segmenta las instancias, define el destino del balanceador y publica el listener HTTPS.
variable "load_balancer_security_group_id" {
  description = "Identificador opcional del grupo de seguridad del balanceador. Si es null se utiliza el grupo administrado por este módulo."
  type        = string
  default     = null
  nullable    = true

  validation {
    condition     = var.load_balancer_security_group_id == null ? true : can(regex("^sg-[0-9a-zA-Z]+$", var.load_balancer_security_group_id))
    error_message = "load_balancer_security_group_id debe ser null o un identificador con formato sg- seguido de caracteres alfanuméricos."
  }
}

variable "health_check_path" {
  description = "Ruta HTTP que el balanceador consulta para determinar la salud de las instancias."
  type        = string
  default     = "/health"
  nullable    = false

  validation {
    condition     = can(regex("^/[^\\s]*$", var.health_check_path)) && length(var.health_check_path) <= 1024
    error_message = "health_check_path debe comenzar con / y no puede contener espacios; el formato requerido es una ruta HTTP como /health."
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
  description = "Tiempo máximo en segundos que el balanceador espera una respuesta de salud."
  type        = number
  default     = 5
  nullable    = false

  validation {
    condition     = var.health_check_timeout == floor(var.health_check_timeout) && var.health_check_timeout >= 2 && var.health_check_timeout <= 120
    error_message = "health_check_timeout debe ser un entero entre 2 y 120 segundos."
  }
}

variable "health_check_healthy_threshold" {
  description = "Cantidad de respuestas correctas consecutivas necesarias para marcar una instancia como saludable."
  type        = number
  default     = 2
  nullable    = false

  validation {
    condition     = var.health_check_healthy_threshold == floor(var.health_check_healthy_threshold) && var.health_check_healthy_threshold >= 2 && var.health_check_healthy_threshold <= 10
    error_message = "health_check_healthy_threshold debe ser un entero entre 2 y 10."
  }
}

variable "health_check_unhealthy_threshold" {
  description = "Cantidad de respuestas fallidas consecutivas necesarias para marcar una instancia como no saludable."
  type        = number
  default     = 2
  nullable    = false

  validation {
    condition     = var.health_check_unhealthy_threshold == floor(var.health_check_unhealthy_threshold) && var.health_check_unhealthy_threshold >= 2 && var.health_check_unhealthy_threshold <= 10
    error_message = "health_check_unhealthy_threshold debe ser un entero entre 2 y 10."
  }
}

variable "health_check_matcher" {
  description = "Código o rango de códigos HTTP que representa una respuesta saludable."
  type        = string
  default     = "200"
  nullable    = false

  validation {
    condition     = can(regex("^[0-9]{3}(-[0-9]{3})?$", var.health_check_matcher))
    error_message = "health_check_matcher debe ser un código HTTP de tres dígitos o un rango como 200-299."
  }
}

variable "instance_ids" {
  description = "Mapa de claves lógicas a identificadores de instancias que deben registrarse en el target group. Null omite los registros; un mapa vacío no es válido."
  type        = map(string)
  default     = null
  nullable    = true

  validation {
    condition = (
      var.instance_ids == null || (
        length(var.instance_ids) > 0 &&
        alltrue([
          for key, instance_id in var.instance_ids :
          length(trimspace(key)) > 0 && can(regex("^i-[0-9a-zA-Z]+$", instance_id))
        ])
      )
    )
    error_message = "instance_ids debe ser null o un mapa no vacío con claves válidas e identificadores de instancia con formato i- seguido de caracteres alfanuméricos."
  }
}

variable "target_group_arn" {
  description = "ARN opcional de un target group existente. Si es null se utiliza el target group administrado por este módulo."
  type        = string
  default     = null
  nullable    = true

  validation {
    condition     = var.target_group_arn == null ? true : can(regex("^arn:aws[a-zA-Z-]*:elasticloadbalancing:[a-z0-9-]+:[0-9]{12}:targetgroup/.+$", var.target_group_arn))
    error_message = "target_group_arn debe ser null o un ARN válido de target group de Elastic Load Balancing."
  }
}

variable "load_balancer_arn" {
  description = "ARN opcional del balanceador que publica el listener HTTPS. Cuando se omite, el listener no se planifica."
  type        = string
  default     = null
  nullable    = true

  validation {
    condition     = var.load_balancer_arn == null ? true : can(regex("^arn:aws[a-zA-Z-]*:elasticloadbalancing:[a-z0-9-]+:[0-9]{12}:loadbalancer/.+$", var.load_balancer_arn))
    error_message = "load_balancer_arn debe ser null o un ARN válido de balanceador de Elastic Load Balancing."
  }
}

variable "certificate_arn" {
  description = "ARN del certificado ACM utilizado para terminar TLS en el listener HTTPS."
  type        = string
  default     = null
  nullable    = true

  validation {
    condition     = var.certificate_arn == null ? true : can(regex("^arn:aws[a-zA-Z-]*:acm:[a-z0-9-]+:[0-9]{12}:certificate/[A-Za-z0-9-]+$", var.certificate_arn))
    error_message = "certificate_arn debe ser null o un ARN válido de certificado de AWS Certificate Manager."
  }
}

variable "tls_policy" {
  description = "Política TLS aprobada para el listener HTTPS del balanceador."
  type        = string
  default     = "ELBSecurityPolicy-TLS13-1-2-2021-06"
  nullable    = false

  validation {
    condition = contains(
      [
        "ELBSecurityPolicy-TLS13-1-2-2021-06",
        "ELBSecurityPolicy-TLS13-1-2-Res-2021-06",
        "ELBSecurityPolicy-TLS-1-2-2017-01",
        "ELBSecurityPolicy-TLS-1-2-Ext-2018-06"
      ],
      var.tls_policy
    )
    error_message = "tls_policy debe ser una política TLS aprobada compatible con TLS 1.2 o superior."
  }
}

locals {
  network_vpc_id = null # TODO(reto): var.vpc_id != null ? var.vpc_id : aws_vpc.notifications.id
  effective_load_balancer_sg_id = null # TODO(reto): var.load_balancer_security_group_id != null ? var.load_balancer_security_group_id : aws_security_group.load_balancer.id
  effective_target_group_arn = null # TODO(reto): var.target_group_arn != null ? var.target_group_arn : aws_lb_target_group.notifications.arn
  listener_prerequisites_present = var.load_balancer_arn != null && var.certificate_arn != null
}

# TODO(reto): implementa este bloque
# resource "aws_security_group" "service" {
# }

# TODO(reto): implementa este bloque
# resource "aws_lb_target_group" "notifications" {
# }

# TODO(reto): implementa este bloque
# resource "aws_lb_target_group_attachment" "notifications" {
# }

# TODO(reto): implementa este bloque
# resource "aws_lb_listener" "https" {
# }

// === ARCHIVO: tests/acceptance/f1.tftest.hcl ===
mock_provider "aws" {
  mock_data "aws_availability_zones" {
    defaults = {
      id       = "us-east-1"
      names    = ["us-east-1a", "us-east-1b", "us-east-1c"]
      zone_ids = ["use1-az1", "use1-az2", "use1-az4"]
    }
  }
}

run "Descubre zonas disponibles y suficientes" {
  command = plan

  module {
    source = "../../modules/baseline"
  }

  variables {
    environment             = "prod"
    min_availability_zones = 2
  }

  assert {
    condition = (
      length(data.aws_availability_zones.available.names) >= 2 &&
      length(data.aws_availability_zones.available.zone_ids) >= 2 &&
      toset(data.aws_availability_zones.available.names) == toset([
        "us-east-1a",
        "us-east-1b",
        "us-east-1c"
      ])
    )
    error_message = "El baseline debe publicar únicamente zonas utilizables y suficientes para el despliegue."
  }
}

run "Detiene el plan si faltan zonas" {
  command = plan

  module {
    source = "../../modules/baseline"
  }

  variables {
    environment             = "prod"
    min_availability_zones = 2
  }

  override_data {
    target = data.aws_availability_zones.available
    values = {
      id       = "us-east-1"
      names    = ["us-east-1a"]
      zone_ids = ["use1-az1"]
    }
  }

  expect_failures = [
    data.aws_availability_zones.available
  ]
}

run "Rechaza un mínimo de zonas inválido" {
  command = plan

  module {
    source = "../../modules/baseline"
  }

  variables {
    min_availability_zones = 1
  }

  expect_failures = [
    var.min_availability_zones
  ]
}

run "Crea un log group gobernado por entorno" {
  command = apply

  module {
    source = "../../modules/baseline"
  }

  variables {
    environment            = "prod"
    log_retention_in_days = 30
    common_tags = {
      Owner = "platform-team"
    }
  }

  assert {
    condition     = aws_cloudwatch_log_group.notifications.name == "/aws/notifications/prod"
    error_message = "El log group debe incluir el servicio y el entorno en su nombre."
  }

  assert {
    condition     = aws_cloudwatch_log_group.notifications.retention_in_days == 30
    error_message = "La retención efectiva del log group debe ser de 30 días."
  }

  assert {
    condition = (
      aws_cloudwatch_log_group.notifications.tags["Environment"] == "prod" &&
      aws_cloudwatch_log_group.notifications.tags["Service"] == "notifications" &&
      aws_cloudwatch_log_group.notifications.tags["Owner"] == "platform-team"
    )
    error_message = "El log group debe propagar las etiquetas comunes y las etiquetas de gobierno del servicio."
  }
}

run "Rechaza una retención no permitida" {
  command = plan

  module {
    source = "../../modules/baseline"
  }

  variables {
    environment            = "prod"
    log_retention_in_days = 2
  }

  expect_failures = [
    var.log_retention_in_days
  ]
}

// === ARCHIVO: tests/acceptance/f2.tftest.hcl ===
mock_provider "aws" {}

variables {
  environment                   = "prod"
  service_name                  = "notifications"
  name_prefix                   = "notifications"
  vpc_cidr                      = "10.40.0.0/16"
  vpc_cidr_block                = "10.40.0.0/16"
  private_subnet_cidrs          = ["10.40.1.0/24", "10.40.2.0/24"]
  availability_zones            = ["us-east-1a", "us-east-1b"]
  availability_zone_names       = ["us-east-1a", "us-east-1b"]
  allowed_cidr_blocks           = ["10.40.0.0/16"]
  allowed_ingress_cidrs         = ["10.40.0.0/16"]
  application_port              = 8080
  app_port                      = 8080
  vpc_id                        = "vpc-0123456789abcdef0"
  allowed_https_cidrs           = ["10.40.0.0/16"]
  load_balancer_security_group_id = "sg-0123456789abcdef0"
  common_tags = {
    Owner      = "platform"
    CostCenter = "CC-100"
  }
  tags = {}
  private_subnets = {
    "private-a" = {
      cidr_block        = "10.40.1.0/24"
      availability_zone = "us-east-1a"
    }
    "private-b" = {
      cidr_block        = "10.40.2.0/24"
      availability_zone = "us-east-1b"
    }
  }
}

run "Planifica una VPC con DNS interno" {
  command = plan

  assert {
    condition     = aws_vpc.notifications.cidr_block == "10.40.0.0/16"
    error_message = "La VPC debe utilizar el bloque CIDR configurado."
  }

  assert {
    condition     = aws_vpc.notifications.enable_dns_support == true
    error_message = "La VPC debe habilitar soporte DNS."
  }

  assert {
    condition     = aws_vpc.notifications.enable_dns_hostnames == true
    error_message = "La VPC debe habilitar nombres DNS internos."
  }

  assert {
    condition     = aws_vpc.notifications.tags["Environment"] == "prod" && aws_vpc.notifications.tags["Owner"] == "platform"
    error_message = "La VPC debe propagar las etiquetas del entorno y las etiquetas comunes."
  }
}

run "Rechaza un CIDR de VPC inválido" {
  command = plan

  variables {
    vpc_cidr = "10.40.0.0/33"
  }

  expect_failures = [var.vpc_cidr]
}

run "Distribuye subredes privadas en dos zonas" {
  command = plan

  assert {
    condition     = length(aws_subnet.private) == 2
    error_message = "Deben planificarse exactamente dos subredes privadas."
  }

  assert {
    condition = toset([
      for subnet in values(aws_subnet.private) : subnet.availability_zone
    ]) == toset(["us-east-1a", "us-east-1b"])
    error_message = "Las subredes deben distribuirse entre dos zonas de disponibilidad distintas."
  }

  assert {
    condition = toset([
      for subnet in values(aws_subnet.private) : subnet.cidr_block
    ]) == toset(["10.40.1.0/24", "10.40.2.0/24"])
    error_message = "Cada subred debe conservar su bloque CIDR configurado."
  }

  assert {
    condition = alltrue([
      for subnet in values(aws_subnet.private) : subnet.map_public_ip_on_launch == false
    ])
    error_message = "Las subredes privadas no deben asignar direcciones IP públicas automáticamente."
  }
}

run "Rechaza una topología de una sola zona" {
  command = plan

  variables {
    private_subnets = {
      "private-a" = {
        cidr_block        = "10.40.1.0/24"
        availability_zone = "us-east-1a"
      }
    }
  }

  expect_failures = [var.private_subnets]
}

run "Limita el balanceador a HTTPS autorizado" {
  command = plan

  variables {
    allowed_https_cidrs = ["10.40.0.0/16", "172.16.0.0/16"]
    app_port            = 8080
  }

  assert {
    condition     = length(aws_security_group.load_balancer.ingress) == 1
    error_message = "El balanceador debe tener una única regla de entrada."
  }

  assert {
    condition     = one(aws_security_group.load_balancer.ingress).from_port == 443 && one(aws_security_group.load_balancer.ingress).to_port == 443
    error_message = "La única entrada del balanceador debe utilizar el puerto TCP 443."
  }

  assert {
    condition     = one(aws_security_group.load_balancer.ingress).protocol == "tcp"
    error_message = "La entrada HTTPS debe utilizar protocolo TCP."
  }

  assert {
    condition = (
      length(one(aws_security_group.load_balancer.ingress).cidr_blocks) == 2 &&
      contains(one(aws_security_group.load_balancer.ingress).cidr_blocks, "10.40.0.0/16") &&
      contains(one(aws_security_group.load_balancer.ingress).cidr_blocks, "172.16.0.0/16")
    )
    error_message = "La entrada HTTPS debe limitarse exactamente a los CIDR autorizados."
  }

  assert {
    condition     = length(aws_security_group.load_balancer.egress) == 1
    error_message = "El balanceador debe tener una única regla de salida."
  }

  assert {
    condition = (
      one(aws_security_group.load_balancer.egress).from_port == 8080 &&
      one(aws_security_group.load_balancer.egress).to_port == 8080 &&
      one(aws_security_group.load_balancer.egress).protocol == "tcp" &&
      contains(one(aws_security_group.load_balancer.egress).cidr_blocks, "10.40.0.0/16")
    )
    error_message = "La salida debe dirigirse únicamente al puerto de aplicación dentro del CIDR de la VPC."
  }
}

run "Bloquea la exposición pública de HTTPS" {
  command = plan

  variables {
    allowed_https_cidrs = ["0.0.0.0/0"]
  }

  expect_failures = [var.allowed_https_cidrs]
}

run "Restringe el acceso a las instancias" {
  command = plan

  variables {
    app_port                        = 8080
    load_balancer_security_group_id = "sg-0123456789abcdef0"
  }

  assert {
    condition     = length(aws_security_group.service.ingress) == 1
    error_message = "Las instancias deben tener una única regla de entrada."
  }

  assert {
    condition     = one(aws_security_group.service.ingress).from_port == 8080 && one(aws_security_group.service.ingress).to_port == 8080
    error_message = "La única entrada de las instancias debe utilizar el puerto de aplicación."
  }

  assert {
    condition     = one(aws_security_group.service.ingress).protocol == "tcp"
    error_message = "La entrada del servicio debe utilizar protocolo TCP."
  }

  assert {
    condition = (
      length(one(aws_security_group.service.ingress).security_groups) == 1 &&
      contains(one(aws_security_group.service.ingress).security_groups, "sg-0123456789abcdef0") &&
      length(one(aws_security_group.service.ingress).cidr_blocks) == 0
    )
    error_message = "La entrada debe originarse exclusivamente en el grupo de seguridad del balanceador, sin CIDR públicos ni SSH."
  }
}

run "Rechaza un puerto de aplicación inválido" {
  command = plan

  variables {
    app_port = 0
  }

  expect_failures = [var.app_port]
}

// === ARCHIVO: tests/acceptance/f3.tftest.hcl ===
mock_provider "aws" {}

variables {
  environment          = "prod"
  service_name         = "notifications"
  name_prefix          = "notifications"
  vpc_cidr             = "10.40.0.0/16"
  vpc_cidr_block       = "10.40.0.0/16"
  private_subnet_cidrs = ["10.40.1.0/24", "10.40.2.0/24"]
  availability_zones   = ["us-east-1a", "us-east-1b"]
  allowed_cidr_blocks  = ["10.40.0.0/16"]
  application_port     = 8080
  app_port             = 8080
  vpc_id               = "vpc-0123456789abcdef0"
  allowed_https_cidrs  = ["10.40.0.0/16"]
  load_balancer_security_group_id = "sg-0123456789abcdef0"
  health_check_path    = "/health"
  instance_ids = {
    "notifications-a" = "i-0123456789abcdef0"
  }
  target_group_arn = "arn:aws:elasticloadbalancing:us-east-1:123456789012:targetgroup/notifications/0123456789abcdef"
  load_balancer_arn = "arn:aws:elasticloadbalancing:us-east-1:123456789012:loadbalancer/app/notifications-internal/1234567890abcdef"
  certificate_arn   = "arn:aws:acm:us-east-1:123456789012:certificate/12345678-1234-1234-1234-123456789012"
  tls_policy        = "ELBSecurityPolicy-TLS13-1-2-2021-06"
  common_tags = {
    Owner      = "platform"
    CostCenter = "CC-100"
  }
  tags = {}
  private_subnets = {
    "private-a" = {
      cidr_block        = "10.40.1.0/24"
      availability_zone = "us-east-1a"
    }
    "private-b" = {
      cidr_block        = "10.40.2.0/24"
      availability_zone = "us-east-1b"
    }
  }
}

run "Configura un target group con health check" {
  command = plan

  variables {
    app_port          = 8080
    health_check_path = "/health"
  }

  assert {
    condition     = aws_lb_target_group.notifications.target_type == "instance"
    error_message = "El target group debe registrar destinos de tipo instance."
  }

  assert {
    condition     = aws_lb_target_group.notifications.protocol == "HTTP"
    error_message = "El target group debe utilizar protocolo HTTP."
  }

  assert {
    condition     = aws_lb_target_group.notifications.port == 8080
    error_message = "El target group debe utilizar el puerto de aplicación 8080."
  }

  assert {
    condition     = aws_lb_target_group.notifications.vpc_id == "vpc-0123456789abcdef0"
    error_message = "El target group debe pertenecer a la VPC configurada."
  }

  assert {
    condition     = one(aws_lb_target_group.notifications.health_check).protocol == "HTTP"
    error_message = "El health check debe utilizar protocolo HTTP."
  }

  assert {
    condition     = one(aws_lb_target_group.notifications.health_check).path == "/health"
    error_message = "El health check debe consultar la ruta /health."
  }

  assert {
    condition = (
      one(aws_lb_target_group.notifications.health_check).interval == 30 &&
      one(aws_lb_target_group.notifications.health_check).timeout == 5 &&
      one(aws_lb_target_group.notifications.health_check).healthy_threshold == 2 &&
      one(aws_lb_target_group.notifications.health_check).unhealthy_threshold == 2
    )
    error_message = "El health check debe aplicar los umbrales configurados."
  }
}

run "Rechaza una ruta de health check inválida" {
  command = plan

  variables {
    health_check_path = "health"
  }

  expect_failures = [var.health_check_path]
}

run "Registra una instancia por attachment" {
  command = apply

  variables {
    instance_ids = {
      "notifications-a" = "i-0123456789abcdef0"
      "notifications-b" = "i-0fedcba9876543210"
    }
    target_group_arn = "arn:aws:elasticloadbalancing:us-east-1:123456789012:targetgroup/notifications/0123456789abcdef"
    app_port         = 8080
  }

  assert {
    condition     = length(aws_lb_target_group_attachment.notifications) == 2
    error_message = "Debe crearse un attachment por cada instancia configurada."
  }

  assert {
    condition = toset(keys(aws_lb_target_group_attachment.notifications)) == toset([
      "notifications-a",
      "notifications-b"
    ])
    error_message = "Las claves de los attachments deben corresponder uno a uno con las claves de instance_ids."
  }

  assert {
    condition     = aws_lb_target_group_attachment.notifications["notifications-a"].target_id == "i-0123456789abcdef0"
    error_message = "El attachment notifications-a debe apuntar a su instancia correspondiente."
  }

  assert {
    condition     = aws_lb_target_group_attachment.notifications["notifications-b"].target_id == "i-0fedcba9876543210"
    error_message = "El attachment notifications-b debe apuntar a su instancia correspondiente."
  }

  assert {
    condition = alltrue([
      for attachment in values(aws_lb_target_group_attachment.notifications) :
      attachment.port == 8080 &&
      attachment.target_group_arn == "arn:aws:elasticloadbalancing:us-east-1:123456789012:targetgroup/notifications/0123456789abcdef"
    ])
    error_message = "Todos los attachments deben usar el puerto de aplicación y el target group configurado."
  }
}

run "Rechaza un registro sin instancias" {
  command = plan

  variables {
    instance_ids = {}
  }

  expect_failures = [var.instance_ids]
}

run "Termina TLS y reenvía al target group" {
  command = plan

  variables {
    load_balancer_arn = "arn:aws:elasticloadbalancing:us-east-1:123456789012:loadbalancer/app/notifications-internal/1234567890abcdef"
    target_group_arn  = "arn:aws:elasticloadbalancing:us-east-1:123456789012:targetgroup/notifications/0123456789abcdef"
    certificate_arn   = "arn:aws:acm:us-east-1:123456789012:certificate/12345678-1234-1234-1234-123456789012"
    tls_policy        = "ELBSecurityPolicy-TLS13-1-2-2021-06"
  }

  assert {
    condition     = aws_lb_listener.https[0].load_balancer_arn == "arn:aws:elasticloadbalancing:us-east-1:123456789012:loadbalancer/app/notifications-internal/1234567890abcdef"
    error_message = "El listener debe asociarse al balanceador configurado."
  }

  assert {
    condition     = aws_lb_listener.https[0].port == 443 && aws_lb_listener.https[0].protocol == "HTTPS"
    error_message = "El listener debe terminar HTTPS en el puerto 443."
  }

  assert {
    condition     = aws_lb_listener.https[0].ssl_policy == "ELBSecurityPolicy-TLS13-1-2-2021-06"
    error_message = "El listener debe aplicar la política TLS aprobada."
  }

  assert {
    condition     = aws_lb_listener.https[0].certificate_arn == "arn:aws:acm:us-east-1:123456789012:certificate/12345678-1234-1234-1234-123456789012"
    error_message = "El listener debe utilizar el certificado ACM configurado."
  }

  assert {
    condition     = one(aws_lb_listener.https[0].default_action).type == "forward"
    error_message = "La acción predeterminada del listener debe reenviar el tráfico."
  }

  assert {
    condition     = one(aws_lb_listener.https[0].default_action).target_group_arn == "arn:aws:elasticloadbalancing:us-east-1:123456789012:targetgroup/notifications/0123456789abcdef"
    error_message = "El reenvío predeterminado debe dirigirse al target group configurado."
  }
}

run "Rechaza un certificado inválido" {
  command = plan

  variables {
    certificate_arn = "certificado-invalido"
  }

  expect_failures = [var.certificate_arn]
}

// === ARCHIVO: modules/network/outputs.tf ===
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

// === ARCHIVO: modules/compute/variables.tf ===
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

// === ARCHIVO: modules/compute/aws_instance_notifications.tf ===
data "aws_ami" "amazon_linux_2023" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }

  filter {
    name   = "state"
    values = ["available"]
  }
}

locals {
  base_tags = merge(
    {
      Environment = var.environment
      Service     = var.service_name
      ManagedBy   = "Terraform"
    },
    var.common_tags,
    var.tags
  )

  instance_subnet_ids         = distinct(var.private_subnet_ids)
  instance_ami_id             = var.ami_id != null ? var.ami_id : data.aws_ami.amazon_linux_2023.id
  instance_security_group_ids = compact([var.service_security_group_id])
  instance_name_prefix        = "${var.name_prefix}-${var.environment}-notifications"
}

resource "aws_instance" "notifications" {
  for_each = { for index, subnet_id in local.instance_subnet_ids : subnet_id => index }

  ami                         = local.instance_ami_id
  instance_type               = var.instance_type
  subnet_id                   = each.key
  vpc_security_group_ids      = local.instance_security_group_ids
  associate_public_ip_address = false
  ebs_optimized               = var.ebs_optimized
  monitoring                  = var.detailed_monitoring

  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 1
    instance_metadata_tags      = "enabled"
  }

  root_block_device {
    volume_size           = var.root_volume_size
    volume_type           = var.root_volume_type
    encrypted             = true
    kms_key_id            = var.ebs_kms_key_id
    delete_on_termination = true

    tags = merge(local.base_tags, {
      Name = "${local.instance_name_prefix}-root-${each.value}"
    })
  }

  tags = merge(local.base_tags, {
    Name = "${local.instance_name_prefix}-${each.value}"
    Role = "notifications-worker"
  })

  lifecycle {
    precondition {
      condition     = length(local.instance_subnet_ids) >= 2
      error_message = "El servicio de notificaciones requiere al menos dos subredes privadas para mantener una instancia por zona."
    }

    precondition {
      condition     = var.service_security_group_id == null ? true : can(regex("^sg-[0-9a-zA-Z]+$", var.service_security_group_id))
      error_message = "service_security_group_id debe ser un identificador de security group válido."
    }
  }
}

locals {
  instance_ids = { for subnet_id, instance in aws_instance.notifications : subnet_id => instance.id }
}

// === ARCHIVO: modules/compute/aws_lb_notifications.tf ===
locals {
  load_balancer_subnet_ids = length(var.load_balancer_subnet_ids) > 0 ? distinct(var.load_balancer_subnet_ids) : distinct(var.private_subnet_ids)
  load_balancer_security_group_ids = compact([
    var.load_balancer_security_group_id
  ])
  load_balancer_name = trim(
    substr(lower("${var.name_prefix}-${var.environment}-notifications-alb"), 0, 32),
    "-"
  )
  effective_application_port = var.app_port != 8080 ? var.app_port : var.application_port

  load_balancer_health_check = {
    enabled             = true
    path                = var.health_check_path
    port                = "traffic-port"
    protocol            = "HTTP"
    interval            = var.health_check_interval
    timeout             = var.health_check_timeout
    healthy_threshold   = var.health_check_healthy_threshold
    unhealthy_threshold = var.health_check_unhealthy_threshold
    matcher             = var.health_check_matcher
  }
}

resource "aws_lb" "notifications" {
  name                       = local.load_balancer_name
  internal                   = true
  load_balancer_type         = "application"
  ip_address_type            = "ipv4"
  security_groups            = local.load_balancer_security_group_ids
  subnets                    = local.load_balancer_subnet_ids
  drop_invalid_header_fields = true
  enable_deletion_protection = var.environment == "prod"
  enable_http2               = true
  idle_timeout               = 60
  desync_mitigation_mode     = "defensive"

  tags = merge(local.base_tags, {
    Name      = local.load_balancer_name
    Component = "load-balancer"
  })

  lifecycle {
    precondition {
      condition     = length(local.load_balancer_subnet_ids) >= 2
      error_message = "El balanceador interno requiere al menos dos subredes privadas para distribuir el tráfico entre zonas."
    }

    precondition {
      condition     = var.load_balancer_security_group_id == null ? true : can(regex("^sg-[0-9a-zA-Z]+$", var.load_balancer_security_group_id))
      error_message = "load_balancer_security_group_id debe ser un identificador de security group válido."
    }

    precondition {
      condition     = var.health_check_timeout <= var.health_check_interval
      error_message = "El health check del balanceador requiere un timeout menor o igual al intervalo configurado."
    }
  }
}

// === ARCHIVO: modules/compute/outputs.tf ===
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

// === ARCHIVO: variables.tf ===
# Entradas del modulo raiz.
#
# Los nombres estan prefijados por dominio para evitar colisiones entre la
# configuracion de entorno, red, computo, health check y TLS. El modulo raiz
# solo compone modulos: estas variables se validan aqui y se cablean hacia
# baseline, network y compute desde main.tf. Los valores por entorno viven en
# environments/<entorno>/terraform.tfvars; nunca se versionan secretos.

variable "environment" {
  description = "Entorno de despliegue del servicio de notificaciones. Determina nombres, etiquetas y retencion de logs."
  type        = string
  default     = "dev"
  nullable    = false

  validation {
    condition     = contains(["dev", "test", "qa", "staging", "prod"], var.environment)
    error_message = "environment debe ser uno de: dev, test, qa, staging o prod."
  }
}

variable "service_name" {
  description = "Nombre logico del servicio. Se propaga a baseline, red y computo para mantener una nomenclatura consistente."
  type        = string
  default     = "notifications"
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{1,38}[a-z0-9]$", var.service_name))
    error_message = "service_name debe usar minusculas, numeros o guiones, comenzar con letra y terminar con un caracter alfanumerico."
  }
}

variable "name_prefix" {
  description = "Prefijo corto de los recursos. Permite aislar despliegues del mismo servicio dentro de una cuenta."
  type        = string
  default     = "notifications"
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{1,28}[a-z0-9]$", var.name_prefix))
    error_message = "name_prefix debe ser un identificador DNS corto, en minusculas y sin espacios."
  }
}

variable "common_tags" {
  description = "Etiquetas comunes aplicadas a todos los recursos del servicio. No deben contener secretos ni informacion sensible."
  type        = map(string)
  default     = {}
  nullable    = false

  validation {
    condition = alltrue([
      for key, value in var.common_tags :
      length(trimspace(key)) > 0 && length(key) <= 128 && length(value) <= 256
    ])
    error_message = "common_tags debe tener claves no vacias de hasta 128 caracteres y valores de hasta 256 caracteres."
  }
}

variable "log_retention_days" {
  description = "Retencion en dias del log group centralizado del servicio. Cero representa retencion indefinida en CloudWatch Logs."
  type        = number
  default     = 30
  nullable    = false

  validation {
    condition = contains(
      [0, 1, 3, 5, 7, 14, 30, 60, 90, 120, 150, 180, 365, 400, 545, 731, 1827, 2192, 2557, 2922, 3288, 3653],
      var.log_retention_days
    )
    error_message = "log_retention_days debe ser un periodo de retencion valido de CloudWatch Logs."
  }
}

variable "network_vpc_cidr" {
  description = "Bloque CIDR IPv4 de la VPC del servicio. Debe tener capacidad para todas las subredes privadas del entorno."
  type        = string
  default     = "10.0.0.0/16"
  nullable    = false

  validation {
    condition     = can(cidrnetmask(var.network_vpc_cidr))
    error_message = "network_vpc_cidr debe ser un bloque CIDR IPv4 valido, por ejemplo 10.0.0.0/16."
  }
}

variable "network_private_subnet_cidrs" {
  description = "Bloques CIDR de las subredes privadas. Se requieren al menos dos para distribuir la carga entre zonas de disponibilidad."
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
  nullable    = false

  validation {
    condition = (
      length(var.network_private_subnet_cidrs) >= 2 &&
      length(var.network_private_subnet_cidrs) <= 6 &&
      length(distinct(var.network_private_subnet_cidrs)) == length(var.network_private_subnet_cidrs) &&
      alltrue([for cidr in var.network_private_subnet_cidrs : can(cidrnetmask(cidr))])
    )
    error_message = "network_private_subnet_cidrs debe contener entre 2 y 6 CIDR IPv4 validos y sin duplicados."
  }
}

variable "network_allowed_ingress_cidrs" {
  description = "CIDR autorizados para alcanzar el balanceador interno por HTTPS. No se permite apertura publica por defecto."
  type        = list(string)
  default     = ["10.0.0.0/16"]
  nullable    = false

  validation {
    condition = (
      length(var.network_allowed_ingress_cidrs) > 0 &&
      length(distinct(var.network_allowed_ingress_cidrs)) == length(var.network_allowed_ingress_cidrs) &&
      alltrue([for cidr in var.network_allowed_ingress_cidrs : can(cidrnetmask(cidr))])
    )
    error_message = "network_allowed_ingress_cidrs debe contener uno o mas CIDR IPv4 validos y sin duplicados."
  }
}

variable "network_min_availability_zones" {
  description = "Cantidad minima de zonas utilizables exigida antes de planificar subredes privadas e instancias."
  type        = number
  default     = 2
  nullable    = false

  validation {
    condition = (
      var.network_min_availability_zones == floor(var.network_min_availability_zones) &&
      var.network_min_availability_zones >= 2 &&
      var.network_min_availability_zones <= 6
    )
    error_message = "network_min_availability_zones debe ser un numero entero entre 2 y 6."
  }
}

variable "compute_instance_type" {
  description = "Tipo de instancia EC2 para el servicio de notificaciones. Debe existir en la region configurada."
  type        = string
  default     = "t3.micro"
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]*\\.[a-z0-9]+$", var.compute_instance_type))
    error_message = "compute_instance_type debe tener el formato de una familia EC2 valida, por ejemplo t3.micro o m5.large."
  }
}

variable "compute_instance_count" {
  description = "Cantidad de instancias del servicio. El valor minimo recomendado mantiene destinos en mas de una zona."
  type        = number
  default     = 2
  nullable    = false

  validation {
    condition     = var.compute_instance_count == floor(var.compute_instance_count) && var.compute_instance_count >= 1 && var.compute_instance_count <= 6
    error_message = "compute_instance_count debe ser un numero entero entre 1 y 6."
  }
}

variable "compute_ami_id" {
  description = "AMI opcional para las instancias. Cuando es null, el modulo compute resuelve la imagen aprobada del servicio."
  type        = string
  default     = null
  nullable    = true

  validation {
    condition     = var.compute_ami_id == null ? true : can(regex("^ami-[0-9a-f]{8,17}$", var.compute_ami_id))
    error_message = "compute_ami_id debe ser null o un identificador con formato ami- seguido de caracteres hexadecimales."
  }
}

variable "compute_root_volume_size_gb" {
  description = "Tamano en GiB del volumen raiz cifrado de cada instancia. Debe soportar la imagen y los logs locales del agente."
  type        = number
  default     = 20
  nullable    = false

  validation {
    condition     = var.compute_root_volume_size_gb == floor(var.compute_root_volume_size_gb) && var.compute_root_volume_size_gb >= 8 && var.compute_root_volume_size_gb <= 512
    error_message = "compute_root_volume_size_gb debe ser un numero entero entre 8 y 512 GiB."
  }
}

variable "compute_enable_detailed_monitoring" {
  description = "Habilita monitoreo detallado de CloudWatch para las instancias. En entornos no productivos puede mantenerse deshabilitado para reducir costo."
  type        = bool
  default     = false
  nullable    = false
}

variable "application_port" {
  description = "Puerto TCP del servicio de notificaciones. La red solo lo permite desde el grupo de seguridad del balanceador."
  type        = number
  default     = 8080
  nullable    = false

  validation {
    condition     = var.application_port == floor(var.application_port) && var.application_port >= 1 && var.application_port <= 65535
    error_message = "application_port debe ser un puerto TCP entero entre 1 y 65535."
  }
}

variable "health_check_path" {
  description = "Ruta HTTP que el balanceador consulta para determinar la salud de cada instancia."
  type        = string
  default     = "/health"
  nullable    = false

  validation {
    condition     = length(var.health_check_path) >= 1 && length(var.health_check_path) <= 128 && startswith(var.health_check_path, "/")
    error_message = "health_check_path debe comenzar con / y tener entre 1 y 128 caracteres."
  }
}

variable "health_check_interval" {
  description = "Intervalo en segundos entre comprobaciones de salud del target group."
  type        = number
  default     = 30
  nullable    = false

  validation {
    condition     = var.health_check_interval == floor(var.health_check_interval) && var.health_check_interval >= 5 && var.health_check_interval <= 300
    error_message = "health_check_interval debe ser un numero entero entre 5 y 300 segundos."
  }
}

variable "health_check_timeout" {
  description = "Tiempo maximo en segundos que el balanceador espera una respuesta de salud antes de marcar el intento como fallido."
  type        = number
  default     = 5
  nullable    = false

  validation {
    condition     = var.health_check_timeout == floor(var.health_check_timeout) && var.health_check_timeout >= 2 && var.health_check_timeout <= 120
    error_message = "health_check_timeout debe ser un numero entero entre 2 y 120 segundos."
  }
}

variable "health_check_healthy_threshold" {
  description = "Cantidad de comprobaciones consecutivas exitosas necesarias para devolver una instancia al servicio."
  type        = number
  default     = 2
  nullable    = false

  validation {
    condition     = var.health_check_healthy_threshold == floor(var.health_check_healthy_threshold) && var.health_check_healthy_threshold >= 2 && var.health_check_healthy_threshold <= 10
    error_message = "health_check_healthy_threshold debe ser un numero entero entre 2 y 10."
  }
}

variable "health_check_unhealthy_threshold" {
  description = "Cantidad de comprobaciones consecutivas fallidas necesarias para retirar una instancia del balanceo."
  type        = number
  default     = 2
  nullable    = false

  validation {
    condition     = var.health_check_unhealthy_threshold == floor(var.health_check_unhealthy_threshold) && var.health_check_unhealthy_threshold >= 2 && var.health_check_unhealthy_threshold <= 10
    error_message = "health_check_unhealthy_threshold debe ser un numero entero entre 2 y 10."
  }
}

variable "health_check_matcher" {
  description = "Codigo o rango de codigos HTTP que el target group considera una respuesta saludable."
  type        = string
  default     = "200"
  nullable    = false

  validation {
    condition     = can(regex("^[1-5][0-9]{2}(-[1-5][0-9]{2})?$", var.health_check_matcher))
    error_message = "health_check_matcher debe ser un codigo HTTP de tres digitos o un rango valido, por ejemplo 200 o 200-299."
  }
}

variable "tls_certificate_arn" {
  description = "ARN del certificado de ACM que termina TLS en el listener HTTPS. Debe aprovisionarse fuera de banda por entorno."
  type        = string
  default     = null
  nullable    = true

  validation {
    condition     = var.tls_certificate_arn == null ? true : can(regex("^arn:aws[a-zA-Z-]*:acm:[a-z0-9-]+:[0-9]{12}:certificate/.+$", var.tls_certificate_arn))
    error_message = "tls_certificate_arn debe ser null o un ARN valido de un certificado de AWS Certificate Manager."
  }
}

variable "tls_policy" {
  description = "Politica de seguridad TLS aplicada al listener HTTPS. Solo se permiten politicas modernas aprobadas por el servicio."
  type        = string
  default     = "ELBSecurityPolicy-TLS13-1-2-2021-06"
  nullable    = false

  validation {
    condition = contains(
      [
        "ELBSecurityPolicy-TLS13-1-2-2021-06",
        "ELBSecurityPolicy-TLS13-1-2-Res-2021-06",
        "ELBSecurityPolicy-TLS-1-2-2017-01",
        "ELBSecurityPolicy-FS-1-2-2019-08"
      ],
      var.tls_policy
    )
    error_message = "tls_policy debe ser una politica TLS aprobada para el listener HTTPS del balanceador."
  }
}

// === ARCHIVO: environments/dev/terraform.tfvars ===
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

// === ARCHIVO: environments/prod/terraform.tfvars ===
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

// === ARCHIVO: main.tf ===
locals {
  common_tags = merge(
    {
      Environment = var.environment
      Service     = var.service_name
      ManagedBy   = "Terraform"
    },
    var.common_tags
  )
}

module "baseline" {
  source = "./modules/baseline"

  environment            = var.environment
  service_name           = var.service_name
  name_prefix            = var.name_prefix
  min_availability_zones = var.network_min_availability_zones
  log_retention_days     = var.log_retention_days
  log_retention_in_days  = var.log_retention_days
  common_tags            = local.common_tags
  tags                   = {}
}

module "network" {
  source = "./modules/network"

  environment             = var.environment
  service_name            = var.service_name
  name_prefix             = var.name_prefix
  vpc_cidr                = var.network_vpc_cidr
  vpc_cidr_block          = var.network_vpc_cidr
  private_subnet_cidrs    = var.network_private_subnet_cidrs
  availability_zones      = module.baseline.availability_zone_names
  availability_zone_names = module.baseline.availability_zone_names
  allowed_cidr_blocks     = var.network_allowed_ingress_cidrs
  allowed_ingress_cidrs   = var.network_allowed_ingress_cidrs
  allowed_https_cidrs     = var.network_allowed_ingress_cidrs
  application_port        = var.application_port
  app_port                = var.application_port
  common_tags             = module.baseline.common_tags
  tags                    = {}

  health_check_path               = var.health_check_path
  health_check_interval           = var.health_check_interval
  health_check_timeout            = var.health_check_timeout
  health_check_healthy_threshold  = var.health_check_healthy_threshold
  health_check_unhealthy_threshold = var.health_check_unhealthy_threshold
  health_check_matcher            = var.health_check_matcher

  instance_ids      = module.compute.instance_ids
  load_balancer_arn = module.compute.load_balancer_arn
  certificate_arn   = var.tls_certificate_arn
  tls_policy        = var.tls_policy
}

module "compute" {
  source = "./modules/compute"

  environment                   = var.environment
  service_name                  = var.service_name
  name_prefix                   = var.name_prefix
  common_tags                   = module.baseline.common_tags
  tags                          = {}
  vpc_id                        = module.network.vpc_id
  private_subnet_ids            = module.network.private_subnet_ids
  load_balancer_subnet_ids      = module.network.private_subnet_ids
  service_security_group_id     = module.network.service_security_group_id
  load_balancer_security_group_id = module.network.load_balancer_security_group_id
  instance_type                 = var.compute_instance_type
  ami_id                        = var.compute_ami_id
  root_volume_size              = var.compute_root_volume_size_gb
  root_volume_type              = "gp3"
  detailed_monitoring           = var.compute_enable_detailed_monitoring
  ebs_optimized                 = true
  application_port              = var.application_port
  app_port                      = var.application_port

  health_check_path                = var.health_check_path
  health_check_interval            = var.health_check_interval
  health_check_timeout             = var.health_check_timeout
  health_check_healthy_threshold   = var.health_check_healthy_threshold
  health_check_unhealthy_threshold = var.health_check_unhealthy_threshold
  health_check_matcher             = var.health_check_matcher

  certificate_arn = var.tls_certificate_arn
  tls_policy      = var.tls_policy
  listener_port   = 443
}

// === ARCHIVO: outputs.tf ===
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
```
