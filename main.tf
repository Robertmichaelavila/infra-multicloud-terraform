module "gcp" {
  source               = "./gcp"
  gcp_vpc_name         = var.gcp_vpc_name
  gcp_vpc_cidr         = var.gcp_vpc_cidr
  gcp_subnet_name      = var.gcp_subnet_name
  gcp_subnet_cidr      = var.gcp_subnet_cidr
  gcp_vm_name          = var.gcp_vm_name
  gcp_vm_machine_type  = var.gcp_vm_machine_type
  gcp_vm_disk_size     = var.gcp_vm_disk_size
  gcp_vm_image         = var.gcp_vm_image
  gcp_ssh_public_key   = var.gcp_ssh_public_key
  gcp_region           = var.gcp_region
  gcp_zone             = var.gcp_zone
}

module "aws" {
  source               = "./aws"
  aws_vpc_name         = var.aws_vpc_name
  aws_vpc_cidr         = var.aws_vpc_cidr
  aws_subnet_cidr      = var.aws_subnet_cidr
  aws_vm_name          = var.aws_vm_name
  aws_vm_instance_type = var.aws_vm_instance_type
  aws_ami_owner        = var.aws_ami_owner
  aws_region           = var.aws_region
  aws_key_name         = var.aws_key_name
}
