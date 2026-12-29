output "vpc_id" {
  value = module.network.network_id
}

output "vpc_self_link" {
  value = module.network.network_self_link
}

output "subnet_ids" {
  value = module.network.subnet_ids
}