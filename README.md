# Aprovisionamiento de Infraestructura con Terraform

El objetivo de este reto es aprovisionar la red y el computo del servicio de notificaciones utilizando Terraform. El servicio de notificaciones es un componente clave en la arquitectura de la plataforma, responsable de enviar alertas y notificaciones a los usuarios. La infraestructura debe ser versionada y desplegada en AWS.

## Informacion General

| Campo | Valor |
|-------|-------|
| **Tema** | Infraestructura como codigo con Terraform |
| **Nivel** | advanced-l2 |
| **Tipo** | practical |
| **Tiempo estimado** | 8 horas |

## Stack

- **Lenguaje:** HCL
- **Framework:** Terraform
- **Version:** Terraform 1.10.x con AWS Provider 5.x

## Fases del Reto

### Fase 0: Configuración del Proyecto

**Objetivo:** Tener el proyecto base del reto funcionando en tu máquina: clonar el repositorio, instalar las herramientas y verificar que compila y arranca antes de empezar a practicar.

**Tiempo estimado:** 15-30 minutos

**Instrucciones:**

- Instala las herramientas para ejecutar el proyecto: Terraform 1.5+.
- Clona el repositorio del reto (el enlace viene en la entrega del reto y en la sección "Repositorio del Proyecto" del PDF) y ábrelo en tu IDE.
- Instala las dependencias y compila ejecutando `terraform init -backend=false && terraform -chdir=modules/baseline init -backend=false && terraform -chdir=modules/compute init -backend=false && terraform -chdir=modules/network init -backend=false && terraform validate && terraform -chdir=modules/baseline validate && terraform -chdir=modules/compute validate && terraform -chdir=modules/network validate` en la raíz del repositorio.
- Confirma que el comando termina sin errores: el proyecto arranca y sus pruebas corren.
- Ubica los archivos de práctica: son los que contienen `TODO(reto)` (búscalos en el repositorio). Lee el README.md y el AGENTS.md antes de empezar.

**Entregable:** El proyecto compila/arranca sin errores con `terraform init -backend=false && terraform -chdir=modules/baseline init -backend=false && terraform -chdir=modules/compute init -backend=false && terraform -chdir=modules/network init -backend=false && terraform validate && terraform -chdir=modules/baseline validate && terraform -chdir=modules/compute validate && terraform -chdir=modules/network validate`.

<details>
<summary>Pistas de conocimiento</summary>

- Los archivos con `TODO(reto)` son el ejercicio: el resto del repositorio ya está resuelto y no hace falta tocarlo.
- Si el comando de verificación falla, revisa la versión de las herramientas instaladas antes de modificar código.
- AGENTS.md describe el reto, el comando de verificación y las reglas del repositorio.

</details>

### Fase 1: Configuración Inicial

**Objetivo:** Configurar el entorno de Terraform y definir los recursos básicos de la infraestructura.

**Tiempo estimado:** 2 horas

**Instrucciones:**

- Implementa p1 y p2 en archivos .tf independientes del módulo baseline; la versión de Terraform y el provider son configuración de soporte, no piezas.
- Ejecuta los casos de aceptación con un proveedor AWS simulado. No se aprueba la fase únicamente con comandos manuales, configuración local o capturas de consola.

**Entregable:** Baseline de Terraform en código, con descubrimiento validado de zonas y un log group gobernado por entorno, verificado sin credenciales reales.

<details>
<summary>Pistas de conocimiento</summary>

- Utiliza el proveedor de AWS en Terraform.
- Define variables y outputs para reutilizar y compartir información entre módulos.

</details>

### Fase 2: Aprovisionamiento de la Red

**Objetivo:** Aprovisionar la red necesaria para el servicio de notificaciones, incluyendo VPC, subredes y grupos de seguridad.

**Tiempo estimado:** 3 horas

**Instrucciones:**

- Implementa p3, p4, p5 y p6 como recursos independientes en modules/network; no entregues una red creada manualmente ni una captura de la consola.
- Conecta la red con los demás módulos mediante entradas y salidas. Ejecuta todos los casos de f2, incluidos CIDR inválido, topología de una sola zona, exposición pública y puerto inválido.

**Entregable:** Módulo de red versionado en Terraform, con VPC, subredes privadas y grupos de seguridad, verificado mediante pruebas de plan con AWS simulado.

<details>
<summary>Pistas de conocimiento</summary>

- Utiliza el recurso `aws_vpc` para crear la VPC.
- Define reglas de seguridad para permitir el tráfico necesario y bloquear el tráfico no deseado.

</details>

### Fase 3: Aprovisionamiento del Computo

**Objetivo:** Aprovisionar el computo necesario para el servicio de notificaciones, incluyendo instancias EC2 y balanceadores de carga.

**Tiempo estimado:** 3 horas

**Instrucciones:**

- Implementa p7, p8, p9, p10 y p11 en archivos .tf independientes de modules/compute y conecta sus dependencias mediante entradas y salidas.
- Demuestra el flujo completo con los casos de aceptación de f3. Un despliegue manual o una comprobación visual del balanceador no sustituye las pruebas de instancias, registro de destinos y listener.

**Entregable:** Módulo de cómputo versionado en Terraform, con instancias EC2, balanceador interno, target group, attachments y listener HTTPS, verificado con apply simulado.

<details>
<summary>Pistas de conocimiento</summary>

- Utiliza el recurso `aws_instance` para crear las instancias EC2.
- Configura el balanceador de carga con el recurso `aws_elb`.

</details>

## Dimensiones Evaluadas

- **queEs**: ¿Qué es Terraform y cómo se utiliza para aprovisionar infraestructura?
- **paraQueSirve**: ¿Para qué sirve aprovisionar la infraestructura con Terraform en este caso?
- **comoSeUsa**: ¿Cómo se usa Terraform para crear recursos en AWS?
- **erroresComunes**: ¿Cuáles son los errores comunes al aprovisionar infraestructura con Terraform?
- **queDecisionesImplica**: ¿Qué decisiones implica el aprovisionamiento de la infraestructura con Terraform?

## Criterios de Evaluacion

- Configuración inicial de Terraform y definición de recursos básicos.
- Aprovisionamiento de la red con VPC, subredes y grupos de seguridad.
- Aprovisionamiento del computo con instancias EC2 y balanceador de carga.

## Mapa de fases

La **Fase 0** es clonar el repositorio, instalar dependencias y correr las pruebas de aceptacion: todas fallan porque la logica de cada pieza esta pendiente.

| Fase | Pieza (skill) | Archivo:simbolo | Criterios | Prueba | Comando |
|------|---------------|-----------------|-----------|--------|---------|
| f1 — Configuración Inicial | Descubrimiento y validación de capacidad regional | `modules/baseline/aws_availability_zones_available.tf:data.aws_availability_zones.available` | La configuración declara la versión requerida de Terraform y el proveedor AWS, y las pruebas se ejecutan sin credenciales ni recursos reales.; Con capacidad regional suficiente, el plan expone las zonas disponibles y el apply simulado crea un log group con nombre, retención y etiquetas del entorno.; El plan se detiene cuando hay menos zonas de las requeridas, el mínimo configurado es inválido o la retención no pertenece a los valores permitidos. | `tests/acceptance/f1.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f1.tftest.hcl` |
| f1 — Configuración Inicial | Gobierno de registros y retención | `modules/baseline/aws_cloudwatch_log_group_notifications.tf:aws_cloudwatch_log_group.notifications` | La configuración declara la versión requerida de Terraform y el proveedor AWS, y las pruebas se ejecutan sin credenciales ni recursos reales.; Con capacidad regional suficiente, el plan expone las zonas disponibles y el apply simulado crea un log group con nombre, retención y etiquetas del entorno.; El plan se detiene cuando hay menos zonas de las requeridas, el mínimo configurado es inválido o la retención no pertenece a los valores permitidos. | `tests/acceptance/f1.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f1.tftest.hcl` |
| f2 — Aprovisionamiento de la Red | Diseño de red y validación de direccionamiento | `modules/network/aws_vpc_notifications.tf:aws_vpc.notifications` | El plan crea una VPC con resolución DNS, al menos dos subredes privadas en zonas distintas y asignación automática de IP pública deshabilitada.; El balanceador solo admite HTTPS desde los CIDR autorizados y las instancias solo admiten el puerto de aplicación originado en el grupo de seguridad del balanceador; no existe acceso SSH.; Las validaciones detienen el plan ante un CIDR de VPC inválido, menos de dos subredes o zonas, el CIDR público 0.0.0.0/0 o un puerto fuera de rango. | `tests/acceptance/f2.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f2.tftest.hcl` |
| f2 — Aprovisionamiento de la Red | Segmentación y alta disponibilidad de red | `modules/network/aws_subnet_private.tf:aws_subnet.private` | El plan crea una VPC con resolución DNS, al menos dos subredes privadas en zonas distintas y asignación automática de IP pública deshabilitada.; El balanceador solo admite HTTPS desde los CIDR autorizados y las instancias solo admiten el puerto de aplicación originado en el grupo de seguridad del balanceador; no existe acceso SSH.; Las validaciones detienen el plan ante un CIDR de VPC inválido, menos de dos subredes o zonas, el CIDR público 0.0.0.0/0 o un puerto fuera de rango. | `tests/acceptance/f2.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f2.tftest.hcl` |
| f2 — Aprovisionamiento de la Red | Control de exposición y mínimo privilegio | `modules/network/aws_security_group_load_balancer.tf:aws_security_group.load_balancer` | El plan crea una VPC con resolución DNS, al menos dos subredes privadas en zonas distintas y asignación automática de IP pública deshabilitada.; El balanceador solo admite HTTPS desde los CIDR autorizados y las instancias solo admiten el puerto de aplicación originado en el grupo de seguridad del balanceador; no existe acceso SSH.; Las validaciones detienen el plan ante un CIDR de VPC inválido, menos de dos subredes o zonas, el CIDR público 0.0.0.0/0 o un puerto fuera de rango. | `tests/acceptance/f2.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f2.tftest.hcl` |
| f2 — Aprovisionamiento de la Red | Segmentación de cargas de trabajo | `modules/network/aws_security_group_service.tf:aws_security_group.service` | El plan crea una VPC con resolución DNS, al menos dos subredes privadas en zonas distintas y asignación automática de IP pública deshabilitada.; El balanceador solo admite HTTPS desde los CIDR autorizados y las instancias solo admiten el puerto de aplicación originado en el grupo de seguridad del balanceador; no existe acceso SSH.; Las validaciones detienen el plan ante un CIDR de VPC inválido, menos de dos subredes o zonas, el CIDR público 0.0.0.0/0 o un puerto fuera de rango. | `tests/acceptance/f2.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f2.tftest.hcl` |
| f3 — Aprovisionamiento del Computo | Aprovisionamiento seguro de cómputo | — | El apply simulado crea una instancia por subred privada, sin IP pública, con volumen raíz cifrado e IMDSv2 obligatorio.; El balanceador interno, el target group, los attachments y el listener HTTPS quedan conectados y el listener reenvía el tráfico al target group.; El plan falla ante un tipo de instancia no permitido, menos de dos subredes, un health check inválido, una colección vacía de instancias o un certificado inválido. | `tests/acceptance/f3.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f3.tftest.hcl` |
| f3 — Aprovisionamiento del Computo | Diseño de balanceo interno resiliente | — | El apply simulado crea una instancia por subred privada, sin IP pública, con volumen raíz cifrado e IMDSv2 obligatorio.; El balanceador interno, el target group, los attachments y el listener HTTPS quedan conectados y el listener reenvía el tráfico al target group.; El plan falla ante un tipo de instancia no permitido, menos de dos subredes, un health check inválido, una colección vacía de instancias o un certificado inválido. | `tests/acceptance/f3.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f3.tftest.hcl` |
| f3 — Aprovisionamiento del Computo | Enrutamiento y comprobación de salud | `modules/network/aws_security_group_service.tf:aws_lb_target_group.notifications` | El apply simulado crea una instancia por subred privada, sin IP pública, con volumen raíz cifrado e IMDSv2 obligatorio.; El balanceador interno, el target group, los attachments y el listener HTTPS quedan conectados y el listener reenvía el tráfico al target group.; El plan falla ante un tipo de instancia no permitido, menos de dos subredes, un health check inválido, una colección vacía de instancias o un certificado inválido. | `tests/acceptance/f3.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f3.tftest.hcl` |
| f3 — Aprovisionamiento del Computo | Registro consistente de destinos | `modules/network/aws_security_group_service.tf:aws_lb_target_group_attachment.notifications` | El apply simulado crea una instancia por subred privada, sin IP pública, con volumen raíz cifrado e IMDSv2 obligatorio.; El balanceador interno, el target group, los attachments y el listener HTTPS quedan conectados y el listener reenvía el tráfico al target group.; El plan falla ante un tipo de instancia no permitido, menos de dos subredes, un health check inválido, una colección vacía de instancias o un certificado inválido. | `tests/acceptance/f3.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f3.tftest.hcl` |
| f3 — Aprovisionamiento del Computo | Terminación TLS y enrutamiento seguro | `modules/network/aws_security_group_service.tf:aws_lb_listener.https` | El apply simulado crea una instancia por subred privada, sin IP pública, con volumen raíz cifrado e IMDSv2 obligatorio.; El balanceador interno, el target group, los attachments y el listener HTTPS quedan conectados y el listener reenvía el tráfico al target group.; El plan falla ante un tipo de instancia no permitido, menos de dos subredes, un health check inválido, una colección vacía de instancias o un certificado inválido. | `tests/acceptance/f3.tftest.hcl` | `terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f3.tftest.hcl` |

## Pruebas de aceptacion

Las pruebas de aceptacion (columna "Prueba" de la tabla) son de **solo lectura**: definen que significa "listo". No las edites, no las borres y no les agregues `skip`; lo que se resuelve es el codigo de cada pieza.

## Verificacion

El proyecto esta listo para trabajar cuando este comando corre sin errores:

```bash
terraform init -backend=false && terraform -chdir=modules/baseline init -backend=false && terraform -chdir=modules/compute init -backend=false && terraform -chdir=modules/network init -backend=false && terraform validate && terraform -chdir=modules/baseline validate && terraform -chdir=modules/compute validate && terraform -chdir=modules/network validate
```

---

*Reto generado automaticamente por Challenge Generator - Pragma*
