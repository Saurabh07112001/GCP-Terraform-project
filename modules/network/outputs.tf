# VPC Outputs
output "vpc_id" {
  description = "ID of the VPC"
  value       = google_compute_network.vpc.id
}

output "vpc_self_link" {
  description = "Self link of the VPC"
  value       = google_compute_network.vpc.self_link
}

# Subnet Outputs
output "subnet_id" {
  description = "ID of the subnet"
  value       = google_compute_subnetwork.subnets.id
}

output "subnet_self_link" {
  description = "Self link of the subnet"
  value       = google_compute_subnetwork.subnets.self_link
}

output "subnet_name" {
  description = "Name of the subnet"
  value       = google_compute_subnetwork.subnets.name
}

# Firewall Outputs
output "firewall_rules" {
  description = "Map of firewall rule names to IDs"
  value       = { for k, v in google_compute_firewall.rules : k => v.id }
}

# NAT Outputs
output "nat_id" {
  description = "ID of Cloud NAT"
  value       = var.enable_nat ? google_compute_router_nat.nat[0].id : null
}

# PSA Outputs
output "psa_connection_id" {
  description = "ID of PSA connection"
  value       = var.enable_psa ? google_service_networking_connection.psa[0].id : null
}