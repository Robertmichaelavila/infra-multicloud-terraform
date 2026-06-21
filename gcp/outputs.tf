output "network" {
  value = {
    vpc_name   = module.network.vpc_name
    subnet_cidr = module.network.subnet_cidr
  }
}

output "vm" {
  value = {
    vm_name     = module.vm.vm_name
    private_ip  = module.vm.private_ip
    public_ip   = module.vm.public_ip
  }
}
