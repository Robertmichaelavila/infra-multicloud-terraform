module "network" {
  source      = "../modules/network"
  cloud       = "gcp"
  vpc_name    = var.gcp_vpc_name
  vpc_cidr    = var.gcp_vpc_cidr
  subnet_name = var.gcp_subnet_name
  subnet_cidr = var.gcp_subnet_cidr
  region      = var.gcp_region
}

module "vm" {
  source     = "../modules/vm"
  cloud      = "gcp"
  vm_name    = var.gcp_vm_name
  machine_type = var.gcp_vm_machine_type
  zone       = var.gcp_zone
  vm_image   = var.gcp_vm_image
  disk_size  = var.gcp_vm_disk_size
  subnet_id  = module.network.subnet_id
  ssh_public_key = var.gcp_ssh_public_key
  tags       = ["ssh"]

  service_account_scopes = [
    "https://www.googleapis.com/auth/devstorage.read_only",
    "https://www.googleapis.com/auth/logging.write",
    "https://www.googleapis.com/auth/monitoring.write",
    "https://www.googleapis.com/auth/service.management.readonly",
    "https://www.googleapis.com/auth/servicecontrol",
    "https://www.googleapis.com/auth/trace.append",
  ]
}
