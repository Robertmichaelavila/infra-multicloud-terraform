variable "gcp_project_id" {
  description = "GCP project ID"
  type        = string
  default     = "multicloud-workshop-499312"
}

variable "gcp_region" {
  description = "GCP region"
  type        = string
  default     = "us-central1"
}

variable "gcp_zone" {
  description = "GCP zone"
  type        = string
  default     = "us-central1-a"
}

variable "gcp_vpc_name" {
  description = "GCP VPC name"
  type        = string
  default     = "vpc-multicloud-gcp"
}

variable "gcp_vpc_cidr" {
  description = "GCP VPC CIDR"
  type        = string
  default     = "10.30.0.0/16"
}

variable "gcp_subnet_name" {
  description = "GCP subnet name"
  type        = string
  default     = "subnet-publica"
}

variable "gcp_subnet_cidr" {
  description = "GCP subnet CIDR"
  type        = string
  default     = "10.30.1.0/24"
}

variable "gcp_vm_name" {
  description = "GCP VM name"
  type        = string
  default     = "vm-patient-service"
}

variable "gcp_vm_machine_type" {
  description = "GCP VM machine type"
  type        = string
  default     = "e2-micro"
}

variable "gcp_vm_disk_size" {
  description = "GCP VM disk size (GB)"
  type        = number
  default     = 30
}

variable "gcp_vm_image" {
  description = "GCP VM image"
  type        = string
  default     = "ubuntu-os-cloud/ubuntu-2404-lts-amd64"
}

variable "gcp_ssh_public_key" {
  description = "GCP SSH public key for VM access"
  type        = string
  default     = "jhb01071971:ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIIwMLLhlu236/dX/JBw1zwS37CeRUCPLtdrxGOO+whae multicloud-lab"
}

variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-2"
}

variable "aws_vpc_name" {
  description = "AWS VPC name"
  type        = string
  default     = "vpc-multicloud-aws"
}

variable "aws_vpc_cidr" {
  description = "AWS VPC CIDR"
  type        = string
  default     = "10.10.0.0/16"
}

variable "aws_subnet_cidr" {
  description = "AWS subnet CIDR"
  type        = string
  default     = "10.10.1.0/24"
}

variable "aws_vm_name" {
  description = "AWS VM name tag"
  type        = string
  default     = "vm-multicloud-aws"
}

variable "aws_vm_instance_type" {
  description = "AWS VM instance type"
  type        = string
  default     = "t2.micro"
}

variable "aws_ami_owner" {
  description = "AWS AMI owner (Canonical)"
  type        = string
  default     = "099720109477"
}

variable "aws_key_name" {
  description = "Nome da Key Pair existente na AWS"
  type        = string
  default     = null
}