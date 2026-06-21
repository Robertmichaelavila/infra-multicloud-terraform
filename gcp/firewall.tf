locals {
  network_id = module.network.vpc_id
}

resource "google_compute_firewall" "allow_ssh_externo" {
  name    = "allow-ssh-externo"
  network = local.network_id

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }

  source_ranges = ["0.0.0.0/0"]
  target_tags   = ["ssh"]
}

resource "google_compute_firewall" "allow_ssh" {
  name    = "allow-ssh"
  network = local.network_id

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }

  source_ranges = ["10.10.0.0/16"]
}

resource "google_compute_firewall" "allow_http" {
  name    = "allow-http"
  network = local.network_id

  allow {
    protocol = "tcp"
    ports    = ["80"]
  }

  source_ranges = ["10.10.0.0/16"]
}

resource "google_compute_firewall" "allow_https" {
  name    = "allow-https"
  network = local.network_id

  allow {
    protocol = "tcp"
    ports    = ["443"]
  }

  source_ranges = ["10.10.0.0/16"]
}

resource "google_compute_firewall" "allow_spring" {
  name    = "allow-spring"
  network = local.network_id

  allow {
    protocol = "tcp"
    ports    = ["8080"]
  }

  source_ranges = ["10.10.0.0/16"]
}

resource "google_compute_firewall" "allow_icmp" {
  name    = "allow-icmp"
  network = local.network_id

  allow {
    protocol = "icmp"
  }

  source_ranges = ["10.10.0.0/16"]
}

resource "google_compute_firewall" "allow_aws_vpn" {
  name    = "allow-aws-vpn"
  network = local.network_id

  allow {
    protocol = "udp"
    ports    = ["500", "4500"]
  }

  source_ranges = ["0.0.0.0/0"]
}
