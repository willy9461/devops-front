# Las credenciales se pasan como Terraform variable sensible
# (var.credentials_json), configurada en el workspace de Terraform Cloud
# de la misma forma que project_id y region.
provider "google" {
  project     = var.project_id
  region      = var.region
  credentials = var.credentials_json
}
