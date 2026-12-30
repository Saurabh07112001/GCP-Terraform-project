resource "google_compute_network" "vpc" {
    name = var.vpc_name
    project = var.project_id
    auto_create_subnetworks = false
    routing_mode = "GLOBAL"    
    }
resource "google_compute_subnetwork" "subnets" {
    name = var.subnet_name
    region = var.region
    ip_cidr_range = var.subnet_cidr
    network = google_compute_network.vpc.id
    project = var.project_id
  
  private_ip_google_access = true

}

resource "google_compute_firewall" "rules" {
  for_each = {for rule in var.firewall_rules : rule.name => rule}

  name = each.value.name
  description = each.value.description
  direction = each.value.direction
  priority = each.value.priority
  network = google_compute_network.vpc.name
  project = var.project_id

  # Source configuration (for INGRESS rules)
  source_ranges = each.value.direction == "INGRESS" ? each.value.source_ranges : null
  source_tags   = each.value.direction == "INGRESS" ? each.value.source_tags : null
  
  # Destination configuration (for EGRESS rules)
  destination_ranges = each.value.direction == "EGRESS" ? each.value.destination_ranges : null
  
  # Target tags (applies to both directions)
  target_tags = each.value.target_tags
  
  dynamic "allow" {
    for_each = each.value.allow
      content {
        protocol = allow.value.protocol
        ports = allow.value.ports
    }
  }

  dynamic "deny" { 
    for_each = each.value.deny
    content {
      protocol = deny.value.protocol
      ports = deny.value.ports
    }
  }
}

resource "google_compute_router" "router" {
  count = var.enable_nat ? 1 : 0
  
  name    = "${var.vpc_name}-router"
  region  = var.region
  network = google_compute_network.vpc.id
  project = var.project_id
  
  bgp {
    asn = 64514
  }
}

resource "google_compute_router_nat" "nat" {
  count = var.enable_nat ? 1 : 0
  
  name                               = "${var.vpc_name}-nat"
  router                             = google_compute_router.router[0].name
  region                             = var.region
  project                            = var.project_id
  nat_ip_allocate_option             = "AUTO_ONLY"
  source_subnetwork_ip_ranges_to_nat = "ALL_SUBNETWORKS_ALL_IP_RANGES"
  
  log_config {
    enable = true
    filter = "ERRORS_ONLY"
  }
}
resource "google_compute_global_address" "psa_range" {
  count = var.enable_psa ? 1 : 0
  
  name          = "${var.vpc_name}-psa"
  purpose       = "VPC_PEERING"
  address_type  = "INTERNAL"
  prefix_length = 16
  network       = google_compute_network.vpc.id
  project       = var.project_id
}

resource "google_service_networking_connection" "psa" {
  count = var.enable_psa ? 1 : 0
  
  network                 = google_compute_network.vpc.id
  service                 = "servicenetworking.googleapis.com"
  reserved_peering_ranges = [google_compute_global_address.psa_range[0].name]
}


