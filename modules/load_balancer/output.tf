output "lb_ip" {
    value = google_compute_global_address.lb.address

}

output "backend_service_names" {
    value = {for k, v in google_compute_backend_service.this : k => v.name }
  
}