# ==============================================================================
# Proyecto raíz que consume los 6 módulos publicados en el Terraform Registry
# privado de la organización Guille-devops. Este archivo NO es un módulo
# reutilizable: es la configuración concreta de este challenge.
# ==============================================================================

# ------------------------------------------------------------------------------
# 1. Red: VPC + subnet + Private Service Access
# ------------------------------------------------------------------------------
module "networking" {
  source  = "app.terraform.io/Guille-devops/networking/google"
  version = "1.0.0"

  project_id   = var.project_id
  region       = var.region
  network_name = "${var.name_prefix}-vpc"
  subnet_name  = "${var.name_prefix}-subnet"
  subnet_cidr  = "10.0.0.0/24"
}

# ------------------------------------------------------------------------------
# 2. Service Account única para runtime (Cloud Run) + build/deploy (Cloud Build)
# ------------------------------------------------------------------------------
module "service_accounts" {
  source  = "app.terraform.io/Guille-devops/service-accounts/google"
  version = "1.0.0"

  project_id = var.project_id

  service_accounts = {
    app = {
      account_id   = "${var.name_prefix}-app"
      display_name = "App Deploy & Runtime SA"
      description  = "Usada por Cloud Run (runtime) y Cloud Build (deploy/trigger)"
      roles = [
        "roles/run.admin",
        "roles/cloudsql.client",
        "roles/secretmanager.secretAccessor",
        "roles/iam.serviceAccountUser",
        "roles/cloudbuild.builds.editor",
        "roles/artifactregistry.writer",
        "roles/logging.logWriter",
      ]
    }
  }
}

# ------------------------------------------------------------------------------
# 3. Base de datos: Cloud SQL con IP privada dentro de la VPC
# ------------------------------------------------------------------------------
module "database" {
  source  = "app.terraform.io/Guille-devops/database/google"
  version = "1.0.0"

  project_id    = var.project_id
  region        = var.region
  network_id    = module.networking.network_id
  instance_name = "${var.name_prefix}-db"

  database_version = "POSTGRES_15"
  tier              = "db-f1-micro"

  database_name = "app_db"
  db_user_name  = "app_user"
  # db_password se omite: el módulo genera una automáticamente y la expone
  # como output sensible (module.database.db_password).

  # Fuerza a que la VPC y su Private Service Access existan antes de crear
  # la instancia (evita condiciones de carrera).
  depends_on = [module.networking]
}

# ------------------------------------------------------------------------------
# 4. Cloud Run: el servicio que sirve el front
# ------------------------------------------------------------------------------
module "cloud_run" {
  source  = "app.terraform.io/Guille-devops/cloud-run/google"
  version = "1.1.0"

  project_id             = var.project_id
  region                 = var.region
  service_name           = "${var.name_prefix}-front"
  image                  = var.initial_image
  service_account_email  = module.service_accounts.emails["app"]
  network_name           = module.networking.network_name
  subnet_name            = module.networking.subnet_name

  env_vars = {
    DB_HOST     = module.database.private_ip_address
    DB_NAME     = module.database.database_name
    DB_USER     = module.database.db_user_name
    # Simplificación para este challenge: la password viaja como variable
    # de entorno plana en vez de vía Secret Manager. Para un entorno real,
    # se recomienda crear el secret en Secret Manager y usar
    # `secret_env_vars` en su lugar.
    DB_PASSWORD = module.database.db_password
  }

  min_instances = 0
  max_instances = 2

  depends_on = [module.database]
}

# ------------------------------------------------------------------------------
# 5. Trigger de Cloud Build: build + push + deploy en cada tag vX.Y.Z
# ------------------------------------------------------------------------------
module "cloudbuild_trigger" {
  source  = "app.terraform.io/Guille-devops/cloudbuild-trigger/google"
  version = "1.0.0"

  project_id             = var.project_id
  region                 = var.region
  trigger_name           = "${var.name_prefix}-deploy-on-tag"
  repo_owner             = var.github_owner
  repo_name              = var.github_repo
  service_account_email  = module.service_accounts.emails["app"]
  cloud_run_service_name = module.cloud_run.service_name
  artifact_registry_repo = "${var.name_prefix}-images"
  image_name              = "front"
}

# ------------------------------------------------------------------------------
# 6. Load Balancer: HTTPS global, cert gestionado, redirects http->https y
#    sin-www->con-www
# ------------------------------------------------------------------------------
module "load_balancer" {
  source  = "app.terraform.io/Guille-devops/load-balance/google"
  version = "1.0.0"

  project_id             = var.project_id
  region                 = var.region
  name                   = "${var.name_prefix}-lb"
  cloud_run_service_name = module.cloud_run.service_name

  depends_on = [module.cloud_run]
}
