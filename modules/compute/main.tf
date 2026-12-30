resource "google_compute_instance" "vm" {
    for_each = var.servers

    name = each.value.vm_name
    machine_type = var.machine_type
    zone = each.value.zone
    tags = each.value.tags




    boot_disk {
      initialize_params {
        image = var.image
        size = 10
      }
    }
  
  network_interface {
    network = var.network
    subnetwork = var.subnetwork

  }

  service_account {
    scopes = ["cloud-platform"]

  }
}

resource "google_compute_instance_group" "unmanaged" {
    for_each = var.servers

    name = each.value.instance_group_name
    zone = each.value.zone
    instances = [google_compute_instance.vm[each.key].self_link]

    named_port {
      name = each.key
      port  = each.value.port
      
    }
}