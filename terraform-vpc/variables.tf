variable "project_id" {
  type    = string
  default = "rkn-gcp-project-384569"
}

variable "region" {
  type    = string
  default = "us-central1"
}

variable "network_name" {
  type    = string
  default = "my-network"
}

variable "subnets" {
  type = map(object({
    name          = string
    ip_cidr_range = string
    region        = string
  }))

  default = {
    "frontend" = {
      name          = "front-end-subnet"
      ip_cidr_range = "10.10.1.0/24"
      region        = "us-central1"
    }

    "backend" = {
      name          = "back-end-subnet"
      ip_cidr_range = "10.10.2.0/24"
      region        = "us-central1"
    }

    "database" = {
      name          = "database-subnet"
      ip_cidr_range = "10.10.3.0/24"
      region        = "us-central1"
    }
  }
}