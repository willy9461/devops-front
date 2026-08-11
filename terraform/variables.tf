variable "project_id" {
  description = "ID del proyecto de GCP (el que ya creaste: revisa la consola, algo como 'local-snow-504721-k6')."
  type        = string
}

variable "region" {
  description = "Región de GCP a usar."
  type        = string
  default     = "us-central1"
}

variable "name_prefix" {
  description = "Prefijo usado para nombrar todos los recursos de este challenge."
  type        = string
  default     = "devops-challenge"
}

variable "github_owner" {
  description = "Tu usuario u organización de GitHub (dueño del repo del front)."
  type        = string
}

variable "github_repo" {
  description = "Nombre del repo de GitHub que contiene el front y su Dockerfile."
  type        = string
  default     = "devops-front"
}

variable "initial_image" {
  description = "Imagen inicial para Cloud Run, usada solo en el primer apply (antes de que exista una imagen real construida por el pipeline de CI/CD)."
  type        = string
  default     = "us-docker.pkg.dev/cloudrun/container/hello"
}

variable "credentials_json" {
  description = "Contenido completo del JSON de la service account (terraform-deployer). Se carga como Terraform variable sensible en el workspace."
  type        = string
  sensitive   = true
}
