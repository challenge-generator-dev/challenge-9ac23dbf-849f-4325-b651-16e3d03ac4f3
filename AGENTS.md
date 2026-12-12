# AGENTS.md

Instrucciones para el agente de IA que abra este repositorio (Claude Code, Cursor, Codex, Copilot, Gemini). Se cargan solas: no hay que pegar nada en ningun chat.

## Que es este repositorio

Es el codigo base de un reto de aprendizaje de Pragma: **Aprovisionamiento de Infraestructura con Terraform**.

| | |
|---|---|
| Tema | Infraestructura como codigo con Terraform |
| Nivel | advanced-l2 |
| Chapter | DevSecOps |
| Especialidad | DevSecOps |
| Stack | HCL / Terraform |
| Patron arquitectonico | Módulos Terraform baseline, network y compute compuestos desde un módulo raíz y parametrizados por entorno, con un archivo .tf por recurso, validaciones de entrada y pruebas aisladas con mock_provider |
| Tiempo estimado | 8 horas |

## Receta del stack

Esqueleto obligatorio:

- `azure-pipelines.yml o .github/workflows/*.yml con stages reales`
- `Dockerfile multi-stage`
- `.dockerignore`
- `main.tf, variables.tf y outputs.tf de Terraform en la raiz del proyecto`
- `environments/{env}/terraform.tfvars`
- `scripts/ con los scripts de build y healthcheck`
- `sonar-project.properties`

Trampas conocidas:

- `required_version` de Terraform va como RANGO (`>= 1.5`), nunca exacto: pineado, el proyecto no corre con otra version instalada.
- Los providers tambien con restriccion flexible (`~> 5.0`).
- El Dockerfile multi-stage necesita que la etapa final copie el artefacto de la etapa de build, no el codigo fuente.

## Tu tarea

Dejar este proyecto en estado **verificable**: que el comando de verificacion corra sin errores. Escribi los archivos en disco, en este repositorio. No generes ZIPs ni archivos adjuntos.

En orden:

1. Corre `terraform init -backend=false && terraform -chdir=modules/baseline init -backend=false && terraform -chdir=modules/compute init -backend=false && terraform -chdir=modules/network init -backend=false && terraform validate && terraform -chdir=modules/baseline validate && terraform -chdir=modules/compute validate && terraform -chdir=modules/network validate` y mira que falla.
2. Completa lo que falte de la lista de abajo: manifiesto de dependencias, punto de entrada, capa de interfaz y las capas del patron declarado.
3. Arregla SOLO los errores que impiden compilar o arrancar.
4. Volve a correr `terraform init -backend=false && terraform -chdir=modules/baseline init -backend=false && terraform -chdir=modules/compute init -backend=false && terraform -chdir=modules/network init -backend=false && terraform validate && terraform -chdir=modules/baseline validate && terraform -chdir=modules/compute validate && terraform -chdir=modules/network validate` hasta que pase.
5. Pará ahí.

## Regla dura: las fases son trabajo del humano

**PROHIBIDO implementar los entregables de las fases.** El valor del reto esta en que la persona los resuelva. Tu trabajo es que tenga un proyecto que arranca; el hueco pedagogico se queda como esta.

No resuelvas nada de esto:

- **Fase 1 — Configuración Inicial**: Baseline de Terraform en código, con descubrimiento validado de zonas y un log group gobernado por entorno, verificado sin credenciales reales.
- **Fase 2 — Aprovisionamiento de la Red**: Módulo de red versionado en Terraform, con VPC, subredes privadas y grupos de seguridad, verificado mediante pruebas de plan con AWS simulado.
- **Fase 3 — Aprovisionamiento del Computo**: Módulo de cómputo versionado en Terraform, con instancias EC2, balanceador interno, target group, attachments y listener HTTPS, verificado con apply simulado.

Distincion operativa:

- **Arreglar** (si): import faltante, tipo que no existe, dependencia sin declarar, error de sintaxis, archivo referenciado que no existe.
- **No tocar** (no): logica de negocio incompleta, validaciones ausentes, secretos hardcodeados, APIs deprecadas que funcionan, concurrencia insegura, patrones mejorables. Eso es lo que la persona tiene que encontrar.

## Superficie de practica (NO completes)

Estos archivos SON el ejercicio de la persona. No los implementes; deja stubs. No toques la logica que el reto pide completar.

- [ ] `modules/baseline/aws_availability_zones_available.tf` — La pieza p1 (Descubrimiento y validación de capacidad regional, fase f1) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `modules/baseline/aws_cloudwatch_log_group_notifications.tf` — La pieza p2 (Gobierno de registros y retención, fase f1) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `modules/network/aws_vpc_notifications.tf` — La pieza p3 (Diseño de red y validación de direccionamiento, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `modules/network/aws_subnet_private.tf` — La pieza p4 (Segmentación y alta disponibilidad de red, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `modules/network/aws_security_group_load_balancer.tf` — La pieza p5 (Control de exposición y mínimo privilegio, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `modules/network/aws_security_group_service.tf` — La pieza p6 (Segmentación de cargas de trabajo, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).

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

## Pruebas de aceptacion y ubicacion de la logica

Las pruebas de aceptacion (columna "Prueba" de la tabla) son de **solo lectura**: definen que significa "listo". No las edites, no las borres y no les agregues `skip`; lo que se resuelve es el codigo de cada pieza.

La logica de cada pieza va en su archivo; no la muevas a otro.

## Lo que falta y tenes que completar

Referencias no verificadas para: .hcl. El analisis estatico no cubre esos lenguajes: que no se haya listado nada NO garantiza que no haya referencias colgando. Corre el comando de verificacion para encontrarlas.

### Presentes (24)

- `versions.tf`
- `providers.tf`
- `modules/baseline/variables.tf`
- `modules/baseline/outputs.tf`
- `modules/network/variables.tf`
- `modules/baseline/aws_availability_zones_available.tf`
- `modules/baseline/aws_cloudwatch_log_group_notifications.tf`
- `modules/network/aws_vpc_notifications.tf`
- `modules/network/aws_subnet_private.tf`
- `modules/network/aws_security_group_load_balancer.tf`
- `modules/network/aws_security_group_service.tf`
- `tests/acceptance/f1.tftest.hcl`
- `tests/acceptance/f2.tftest.hcl`
- `tests/acceptance/f3.tftest.hcl`
- `modules/network/outputs.tf`
- `modules/compute/variables.tf`
- `modules/compute/aws_instance_notifications.tf`
- `modules/compute/aws_lb_notifications.tf`
- `modules/compute/outputs.tf`
- `variables.tf`
- `environments/dev/terraform.tfvars`
- `environments/prod/terraform.tfvars`
- `main.tf`
- `outputs.tf`

### Capas del patron declarado

Son las capas que la propuesta arquitectonica plantea, marcadas segun existan hoy en el repo. Orientan donde poner el codigo nuevo; no son una condicion para compilar.

- `.` (ausente)
- `modules` (presente)
- `modules/baseline` (presente)
- `modules/baseline/tests` (ausente)
- `modules/network` (presente)
- `modules/network/tests` (ausente)
- `modules/compute` (presente)
- `modules/compute/tests` (ausente)
- `environments` (presente)
- `environments/dev` (presente)
- `environments/prod` (presente)

## Verificacion

```bash
terraform init -backend=false && terraform -chdir=modules/baseline init -backend=false && terraform -chdir=modules/compute init -backend=false && terraform -chdir=modules/network init -backend=false && terraform validate && terraform -chdir=modules/baseline validate && terraform -chdir=modules/compute validate && terraform -chdir=modules/network validate
```

El comando tiene que pasar SIN implementar los archivos de la superficie de practica: solo andamiaje.

Ese comando pasando es la definicion de "terminado" para vos.

## Convenciones que tenes que respetar

- Un solo ecosistema: no declares librerias de otro lenguaje ni mezcles gestores de paquetes.
- Toda libreria que uses tiene que estar declarada en el manifiesto de dependencias.
- Todo import declarado tiene que usarse; todo tipo usado tiene que existir o venir de una dependencia declarada.
- El patron es **Módulos Terraform baseline, network y compute compuestos desde un módulo raíz y parametrizados por entorno, con un archivo .tf por recurso, validaciones de entrada y pruebas aisladas con mock_provider**: los contratos (interfaces, puertos) los define la capa interna y los implementa la externa, nunca al revés.
- Los archivos que crees llevan implementacion real, no stubs: sin `TODO`, sin cuerpos vacios, sin `// getters y setters`.

## Contexto del candidato

Sirve para calibrar el nivel del codigo, no para resolver las fases.

- Perfil: Chapter DevOps, Especialidad Ingenieria, Tecnología Terraform, Advanced L2
- Brecha que el reto ataca: Aprovisionar infraestructura con Terraform (corrida e2e agente-1)
- Mision: Versionar la infraestructura del servicio de notificaciones

---

*Generado por Challenge Generator — Pragma. `README.md` tiene el enunciado completo del reto para la persona. `PROMPT_MEJORA.md` es la variante para pegar en un chat, si se prefiere ese flujo.*
