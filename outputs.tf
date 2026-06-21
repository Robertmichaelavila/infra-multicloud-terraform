output "gcp_vpc_name" {
  value       = module.gcp.network.vpc_name
  description = "GCP VPC name"
}

output "gcp_subnet_cidr" {
  value       = module.gcp.network.subnet_cidr
  description = "GCP subnet CIDR"
}

output "gcp_vm_name" {
  value       = module.gcp.vm.vm_name
  description = "GCP VM name"
}

output "gcp_vm_private_ip" {
  value       = module.gcp.vm.private_ip
  description = "GCP VM private IP"
}

output "gcp_vm_public_ip" {
  value       = module.gcp.vm.public_ip
  description = "GCP VM public IP"
}

output "aws_vpc_id" {
  value       = module.aws.network.vpc_id
  description = "AWS VPC ID"
}

output "aws_subnet_cidr" {
  value       = module.aws.network.subnet_cidr
  description = "AWS subnet CIDR"
}

output "aws_vm_id" {
  value       = module.aws.vm.vm_id
  description = "AWS VM ID"
}

output "aws_vm_private_ip" {
  value       = module.aws.vm.private_ip
  description = "AWS VM private IP"
}
