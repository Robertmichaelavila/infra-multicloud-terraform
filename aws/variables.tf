variable "aws_vpc_name" {}
variable "aws_vpc_cidr" {}
variable "aws_subnet_cidr" {}
variable "aws_vm_name" {}
variable "aws_vm_instance_type" {}
variable "aws_ami_owner" {}
variable "aws_region" {}
variable "aws_key_name" {
  description = "Nome da Key Pair da AWS"
  type        = string
}
