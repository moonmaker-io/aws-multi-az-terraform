# Arquitectura AWS Multi-AZ de 3 Capas con Terraform

![Terraform CI](https://github.com/moonmaker-io/aws-multi-az-terraform/actions/workflows/terraform-ci.yml/badge.svg)

Proyecto modular de Infraestructura como Código (IaC) que despliega una arquitectura web de 3 capas, altamente disponible y segura en AWS usando **Terraform**, diseñada bajo los principios del **AWS Well-Architected Framework** y optimización de costos (FinOps).

## Descripción General de la Arquitectura

El tráfico fluye estrictamente desde la capa pública hacia subredes privadas aisladas a través de dos Zonas de Disponibilidad (`us-east-1a` y `us-east-1b`):

```text
Internet
   │
   ▼
Application Load Balancer (Subredes Públicas: AZ-a, AZ-b)
   │  (SG: HTTP 80 desde 0.0.0.0/0)
   ▼
Auto Scaling Group / EC2 Amazon Linux 2023 (Subredes Privadas de App)
   │  (SG: HTTP 80 solo desde el SG del ALB | Rol IAM para SSM Session Manager)
   ▼
RDS PostgreSQL 16 (Subredes Privadas de Base de Datos)
      (SG: TCP 5432 solo desde el SG de App | Sin acceso público)
```

## Decisiones Clave de Diseño

- **Seguridad y Mínimo Privilegio:** Los *Security Groups* encadenados garantizan que no exista acceso directo desde internet a las instancias EC2 ni a RDS. El puerto SSH (22) permanece cerrado; la administración de instancias se realiza mediante **AWS Systems Manager (SSM Session Manager)** usando un *IAM Instance Profile*.
- **FinOps / Optimización de Costos:**
  - `enable_nat_gateway` está configurado en `false` por defecto para evitar cargos por hora del NAT Gateway durante desarrollo y pruebas.
  - `rds_multi_az` está en `false` por defecto y utiliza `db.t3.micro` para aprovechar el nivel gratuito, pudiéndose activar con una sola variable.
- **Estructura Modular:** Separado en módulos reutilizables (`networking`, `security`, `compute`, `database`) consumidos desde `environments/dev`.
- **Integración Continua (CI) Automatizada:** GitHub Actions ejecuta `terraform fmt -check`, `terraform init -backend=false` y `terraform validate` en cada *push* y *pull request*.

## Estructura del Proyecto

```text
aws-multi-az-terraform/
├── .github/workflows/terraform-ci.yml
├── docs/
├── environments/dev/
├── modules/
│   ├── networking/
│   ├── security/
│   ├── compute/
│   └── database/
└── scripts/user_data.sh
```

## Uso

1. Copia el archivo de ejemplo de variables y define una contraseña segura para la base de datos:
   ```bash
   cd environments/dev
   cp terraform.tfvars.example terraform.tfvars
   ```
2. Inicializa y valida la configuración:
   ```bash
   terraform init -backend=false
   terraform validate
   ```
3. Despliega la infraestructura (requiere credenciales de AWS configuradas):
   ```bash
   terraform init
   terraform plan
   terraform apply
   ```
4. **Limpia los recursos al terminar para evitar cargos continuos:**
   ```bash
   terraform destroy
   ```

## Autor

Desarrollado por **Gabriel Isaías** ([moonmaker-io](https://github.com/moonmaker-io)) — AWS Certified Solutions Architect – Associate.
