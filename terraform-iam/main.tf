terraform {
  required_providers {
    google = {
      source = "hashicorp/google"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
}

# module "developer" {
#   source = "./modules"

#   project_id   = var.project_id
#   account_id   = var.account_id
#   display_name = var.display_name

#   roles = var.roles
# }

# module "monitoring" {
#     source = "./modules"

#     project_id = var.project_id
#     account_id = var.monitoring_account_id
#     display_name = var.monitoring_account_display_name
#     roles = var.monitoring_account_roles
# }


module "service_account" {
    for_each = var.service_accounts

    source = "./modules"

    project_id = var.project_id
    account_id = each.value.account_id
    display_name = each.value.display_name
    roles = each.value.roles
}