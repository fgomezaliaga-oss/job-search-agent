terraform {
  required_version = ">= 1.5.0"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
  }
}

# ============================================================
# PROVIDER
# ============================================================

provider "google" {
  project = var.gcp_project_id
  region  = var.gcp_region
  zone    = var.gcp_zone
}

# ============================================================
# NETWORK — IP Estática
# ============================================================

resource "google_compute_address" "agent_ip" {
  name         = "recruiter-agent-ip"
  address_type = "EXTERNAL"
  region       = var.gcp_region
}

# ============================================================
# FIREWALL — Acceso restringido a tu IP
# ============================================================

resource "google_compute_firewall" "allow_n8n" {
  name    = "recruiter-allow-n8n-from-my-ip"
  network = "default"

  allow {
    protocol = "tcp"
    ports    = ["5678"]
  }

  source_ranges = ["${var.my_ip}/32"]
  target_tags   = ["recruiter-agent"]
  description   = "Permite acceso a n8n solo desde tu IP"
}

resource "google_compute_firewall" "allow_ssh" {
  name    = "recruiter-allow-ssh-from-my-ip"
  network = "default"

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }

  source_ranges = ["${var.my_ip}/32"]
  target_tags   = ["recruiter-agent"]
  description   = "Permite SSH solo desde tu IP"
}

# ============================================================
# COMPUTE ENGINE — VM Principal
# ============================================================

resource "google_compute_instance" "agent_vm" {
  name         = "recruiter-agent"
  machine_type = var.machine_type
  zone         = var.gcp_zone

  tags = ["recruiter-agent"]

  boot_disk {
    initialize_params {
      image = "ubuntu-os-cloud/ubuntu-2404-lts-amd64"
      size  = var.disk_size_gb
      type  = "pd-balanced"
    }
  }

  network_interface {
    network = "default"
    access_config {
      nat_ip = google_compute_address.agent_ip.address
    }
  }

  metadata = {
    startup-script = templatefile("${path.module}/scripts/startup.sh", {
      n8n_user          = var.n8n_user
      n8n_password      = var.n8n_password
      claude_api_key    = var.claude_api_key
      adzuna_app_id     = var.adzuna_app_id
      adzuna_app_key    = var.adzuna_app_key
      callmebot_api_key = var.callmebot_api_key
      machine_type      = var.machine_type
    })
  }

  scheduling {
    automatic_restart   = true
    on_host_maintenance = "MIGRATE"
  }

  service_account {
    scopes = [
      "https://www.googleapis.com/auth/logging.write",
      "https://www.googleapis.com/auth/monitoring.write",
    ]
  }

  lifecycle {
    ignore_changes = [metadata["startup-script"]]
  }

  allow_stopping_for_update = true
}
