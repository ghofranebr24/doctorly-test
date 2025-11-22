# Each resource in GCP will automatically use this provider configuration
terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
  }
}

provider "google" {
  project = var.gcp_project_id
  region  = var.gcp_region
  
  # Optional: Use default labels for all resources
  default_labels = {
    environment = var.environment
    managed_by  = "terraform"
    project     = var.project_name
  }
}
