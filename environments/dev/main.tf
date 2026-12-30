module "network" {
  source = "../../modules/network"
  
  project_id  = var.project_id
  region      = var.region
  env         = var.env
  vpc_name    = "${var.env}-vpc"
  subnet_name = "${var.env}-subnet"
  subnet_cidr = var.subnet_cidr
  
  firewall_rules = [ 
    {
        name = "allow-iap"
        description = "Allow SSH"
        direction = "INGRESS"
        priority = 1000
        source_ranges = ["5.235.240.0/20"]
        target_tags = ["iap-vm"]

        allow = [
            {
                protocol = "tcp"
                ports = ["22"]
            }
        ]
    },
    # Rule 2: Allow Egress
    {
      name               = "allow-egress"
      description        = "Allow outbound HTTP/HTTPS traffic"
      direction          = "EGRESS"
      priority           = 1000
      source_tags        = ["iap-vm"]        # From VMs with this tag
      destination_ranges = ["0.0.0.0/0"]    # To anywhere
      
      allow = [
        {
          protocol = "tcp"
          ports    = ["443", "80"]  # HTTPS and HTTP
        }
      ]
    },
    
    # Rule 3: Load Balancer Health Checks (Port Range 10100-10199)
    {
      name          = "hmcl-fwr-lb-health-check-101"
      description   = "Allow Load Balancer health checks on ports 10100-10199"
      direction     = "INGRESS"
      target_tags   = ["lb-backend-101"]
      priority      = 1000
      source_ranges = ["35.191.0.0/16", "130.211.0.0/22"]  # Google Cloud health check ranges
      # No target_tags = applies to all instances
      
      allow = [
        {
          protocol = "tcp"
          ports    = ["10100-10199"]
        }
      ]
    },
    
    # Rule 4: Load Balancer Health Checks (Port Range 10000-10099)
    {
      name          = "hmcl-fwr-lb-health-check-100"
      description   = "Allow Load Balancer health checks on ports 10000-10099"
      direction     = "INGRESS"
      priority      = 1000
      source_ranges = ["35.191.0.0/16", "130.211.0.0/22"] 
      target_tags   = ["lb-backend-101"] # Google Cloud health check ranges
      # No target_tags = applies to all instances
      
      allow = [
        {
          protocol = "tcp"
          ports    = ["10000-10099"]
        }
      ]
    }
  ]
  
  enable_nat = true
  enable_psa = true
}

#database module

module "database" {
  source = "../../modules/database"

  project_id = var.project_id
  region = var.region
  env = var.env

  instance_name = "sql-01"
  tier = var.sql_tier

  vpc_self_link = module.network.vpc_self_link
  psa_connection_id = module.network.psa_connection_id

  db_name = "appdb"
  db_user = "appuser"
  db_password = var.db_password

  deletion_protection = false
}

module "storage" {
  source = "../../modules/storage"

  project_id = var.project_id
  region = var.region
  env = var.region

  assets_bucket_name = "loki777"
  app_bucket_name = "thor777"
  assets_bucket_location = var.region
  app_bucket_location = var.region
  

  lifecycle_delete_days = 30

  
}

module "compute" {
  source = "../../modules/compute"

  project_id = var.project_id
  region = var.region
  env = var.env
  network    = module.network.vpc_id
  subnetwork = module.network.subnet_id

  servers = {
    thor = {
      vm_name = "thor777"
      zone = var.zones[0]
      instance_group_name = "thor-instance-group"
      port = 1011
      tags = ["lb-backend-101","iap-vm"]
    }

    loki = {
      vm_name = "loki777"
      instance_group_name = "loki-instance-group"
      zone = var.zones[1]
      port = 1022
      tags = ["lb-backend-101","iap-vm"]
     
    }
  }

  
}

data "google_compute_instance_group" "thor" {
  project = var.project_id
  name = "thor-instance-group"
  zone = "asia-south1-a"

}

data "google_compute_instance_group" "loki" {
  project = var.project_id
  name = "loki-instance-group"
  zone = "asia-south1-b"
  
}

module "load_balancer" {
  source = "../../modules/load_balancer"
  project_id = var.project_id
  env = "dev"
  network = data.google_compute_instance_group.thor.network
  
  default_backend = "thor"
  backends = {
    thor = {
      instance_group_name = data.google_compute_instance_group.thor.self_link
      paths = ["/thor" , "/thor/*"]
      health_check_path = "/thor/healthz"

      port_name = tolist(data.google_compute_instance_group.thor.named_port)[0].name
       port = tolist(data.google_compute_instance_group.thor.named_port)[0].port

    }
    loki = {
      instance_group_name = data.google_compute_instance_group.loki.self_link
      paths          = ["/loki", "/loki/*"]
      health_check_path = "/loki/healthz" # change to your app's path
      port_name      = tolist(data.google_compute_instance_group.loki.named_port)[0].name
      port           = tolist(data.google_compute_instance_group.loki.named_port)[0].port

    }
  }
}