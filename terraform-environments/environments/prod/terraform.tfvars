region = "us-central1"
project_id = "rkn-gcp-project-457869"

network_name = "my-network"

subnets = {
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