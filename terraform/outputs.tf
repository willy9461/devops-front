output "site_url" {
  description = "URL pública del sitio (https, con www)."
  value       = module.load_balancer.url
}

output "load_balancer_ip" {
  description = "IP pública del Load Balancer."
  value       = module.load_balancer.ip_address
}

output "cloud_run_url" {
  description = "URL directa de Cloud Run (*.run.app), útil para probar sin esperar al certificado del LB."
  value       = module.cloud_run.url
}

output "db_private_ip" {
  description = "IP privada de la instancia de Cloud SQL."
  value       = module.database.private_ip_address
}

output "db_password" {
  description = "Password generada para el usuario de base de datos."
  value       = module.database.db_password
  sensitive   = true
}

output "cloudbuild_trigger_id" {
  description = "ID del trigger de Cloud Build."
  value       = module.cloudbuild_trigger.trigger_id
}

output "artifact_registry_image_uri" {
  description = "URI de la imagen que construye el pipeline de CI/CD."
  value       = module.cloudbuild_trigger.image_uri
}
