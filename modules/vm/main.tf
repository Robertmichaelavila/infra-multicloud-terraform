data "aws_ami" "ubuntu" {
  count = var.cloud == "aws" ? 1 : 0
  owners = [var.ami_owner]

  most_recent = true

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

resource "google_compute_instance" "vm" {
  count        = var.cloud == "gcp" ? 1 : 0
  name         = var.vm_name
  machine_type = var.machine_type
  zone         = var.zone

  boot_disk {
    initialize_params {
      image = var.vm_image
      size  = var.disk_size
    }
  }

  network_interface {
    subnetwork = var.subnet_id

    access_config {
      network_tier = "PREMIUM"
    }
  }

  metadata = {
    ssh-keys = var.ssh_public_key
  }

  tags = var.tags

  service_account {
    scopes = var.service_account_scopes
  }
}

resource "aws_instance" "vm" {
  count         = var.cloud == "aws" ? 1 : 0
  ami           = data.aws_ami.ubuntu[0].id
  instance_type = var.machine_type
  subnet_id     = var.subnet_id

  vpc_security_group_ids = var.security_group_ids

  associate_public_ip_address = true

  key_name = var.aws_key_name

  tags = { Name = var.vm_name }
}
