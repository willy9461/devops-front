terraform {
  required_version = ">= 1.5.0"

  cloud {
    # Completar con tu organización y el nombre del workspace que vas a
    # crear en Terraform Cloud (Paso 12 de la guía).
    organization = "Guille-devops"

    workspaces {
      name = "devops-challenge-cloudrun"
    }
  }

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = ">= 5.0, < 7.0"
    }
  }
}
