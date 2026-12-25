output "network_id" {
  value = google_compute_network.main.id
}

output "network_self_link" {
  value = google_compute_network.main.self_link
}

output "subnet_ids" {
  value = {
    for name, subnet in google_compute_subnetwork.main :
    name => subnet.id
  }
}

output "subnet_self_links" {
  value = {
    for name, subnet in google_compute_subnetwork.main :
    name => subnet.self_link
  }
}