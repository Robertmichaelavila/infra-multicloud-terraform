output "network" {
  value = {
    vpc_id     = module.network.vpc_id
    subnet_cidr = module.network.subnet_cidr
  }
}

output "vm" {
  value = {
    vm_id       = module.vm.vm_id
    private_ip  = module.vm.private_ip
  }
}
