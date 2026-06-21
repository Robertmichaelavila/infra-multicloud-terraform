output "vpc_id" {
  value = var.cloud == "gcp" ? google_compute_network.vpc[0].id : aws_vpc.vpc[0].id
}

output "vpc_name" {
  value = var.cloud == "gcp" ? google_compute_network.vpc[0].name : aws_vpc.vpc[0].tags_all["Name"]
}

output "subnet_id" {
  value = var.cloud == "gcp" ? google_compute_subnetwork.subnet[0].id : aws_subnet.subnet[0].id
}

output "subnet_cidr" {
  value = var.cloud == "gcp" ? google_compute_subnetwork.subnet[0].ip_cidr_range : aws_subnet.subnet[0].cidr_block
}
