output "vm_id" {
  value = var.cloud == "gcp" ? google_compute_instance.vm[0].id : aws_instance.vm[0].id
}

output "vm_name" {
  value = var.cloud == "gcp" ? google_compute_instance.vm[0].name : aws_instance.vm[0].tags_all["Name"]
}

output "private_ip" {
  value = var.cloud == "gcp" ? google_compute_instance.vm[0].network_interface[0].network_ip : aws_instance.vm[0].private_ip
}

output "public_ip" {
  value = var.cloud == "gcp" ? google_compute_instance.vm[0].network_interface[0].access_config[0].nat_ip : aws_instance.vm[0].public_ip
}
