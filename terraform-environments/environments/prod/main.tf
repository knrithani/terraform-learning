terraform {
  required_providers {
    google = {
        source = "hashicorp/google"
    }
  }

  backend "gcs" {
    bucket = "tf-state-prod"
    prefix = "terraform/environments/prod"
  }
}

provider "google" {
  region = var.region
  project = var.project_id
}

module "network" {
    source = "../../modules/network"

    network_name = var.network_name
    subnets = var.subnets
}
