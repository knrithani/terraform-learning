variable "region" {
  type = string
}

variable "project_id"{
    type = string
}

variable "network_name" {
  type = string
}

variable "subnets" {
  type = map(object({
    name          = string
    ip_cidr_range = string
    region        = string
  }))
}