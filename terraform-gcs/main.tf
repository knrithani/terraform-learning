terraform {
  required_providers {
    google = {
        source = "hashicorp/google"
    }
  }
}

provider "google" {
  project = var.project_id
  region = var.region
}

module "stotage_bucket" {
    source = "./modules/storage"
    bucket_name = var.bucket_name
    region = var.region
}