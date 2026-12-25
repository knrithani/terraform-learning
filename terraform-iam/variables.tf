variable "project_id" {
  type    = string
  default = "rkn-gcp-project-384569"
}

variable "region" {
  type    = string
  default = "us-central1"
}

variable "account_id" {
  type    = string
  default = "sa-developer"
}

variable "display_name" {
  type    = string
  default = "Developer service account"
}

variable "roles" {
  type    = set(string)
  default = ["storage.objectViewer", "compute.viewer"]
}

variable "monitoring_account_id" {
    type = string
    default = "monitoring-admin"
}

variable "monitoring_account_display_name" {
  type = string
  default = "Monitoring service account"
}

variable "monitoring_account_roles" {
  type = set(string)
  default = ["monitoring.viewer", "monitoring.admin"]
}

variable "service_accounts" {
  type = map(object(
    {
        account_id = string
        display_name = string
        roles = set(string)
    }
  ))

  default = {
    "developer" = {
        account_id = "sa-developer"
        display_name = "Developer service account"
        roles = ["storage.objectViewer", "compute.viewer"]
    }

    "monitoring" = {
        account_id = "monitoring-admin"
        display_name = "Monitoring service account"
        roles = ["monitoring.viewer", "monitoring.admin"]
    }

  }
}