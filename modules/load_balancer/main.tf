resource "google_compute_global_address" "lb" {
    project = var.project_id
    name = "${var.env}-lb-ip"
  
}

resource "google_compute_health_check" "http" {
    for_each = var.backends

    project = var.project_id
    name = "${var.env}-${each.key}-hc"
    check_interval_sec = 10
    timeout_sec = 5
    healthy_threshold = 2
    unhealthy_threshold = 3

    http_health_check {
        port_specification = "USE_SERVING_PORT"
        request_path = each.value.health_check_path
        }

        lifecycle {
          create_before_destroy = true
        }
}

#one backend service per instance group. 

resource "google_compute_backend_service" "this" {
    for_each = var.backends

    project = var.project_id
    name = "${var.env}-${each.key}-backend"
    protocol = "HTTP"
    port_name = each.value.port_name
    load_balancing_scheme = "EXTERNAL_MANAGED"
    timeout_sec = 30
    health_checks = [google_compute_health_check.http[each.key].id]

    backend {
      group = each.value.instance_group_name
      balancing_mode = "UTILIZATION"
      max_utilization = 0.8
      capacity_scaler = 1.0
    }
  
}

#URL map(path routing)
resource "google_compute_url_map" "this" {
    project = var.project_id
    name = "${var.env}-lb-url-map"
    default_service = google_compute_backend_service.this[var.default_backend].id

    host_rule {
      hosts = ["*"]
      path_matcher = "paths"

    }

    path_matcher {
      name = "paths"
      default_service = google_compute_backend_service.this[var.default_backend].id

      dynamic "path_rule" {
          for_each = var.backends
          content {
              paths = path_rule.value.paths
              service = google_compute_backend_service.this[path_rule.key].id

          }
        }
      
      }
}
resource "google_compute_target_http_proxy" "this" {
    project = var.project_id
    name = var.project_id
    url_map = google_compute_url_map.this.id

  }

resource "google_compute_global_forwarding_rule" "http" {
  project = var.project_id
  name = "${var.env}-lb-http-rule"
  ip_address = google_compute_global_address.lb.id
  ip_protocol = "TCP"
  port_range = "80"
  target = google_compute_target_http_proxy.this.id
  load_balancing_scheme = "EXTERNAL_MANAGED"
}