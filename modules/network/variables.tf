variable "cloud" {
  description = "Cloud provider: gcp or aws"
  type        = string
  validation {
    condition     = contains(["gcp", "aws"], var.cloud)
    error_message = "Cloud must be 'gcp' or 'aws'."
  }
}

variable "vpc_name" {
  description = "VPC name"
  type        = string
}

variable "vpc_cidr" {
  description = "VPC CIDR block"
  type        = string
}

variable "subnet_name" {
  description = "Subnet name"
  type        = string
}

variable "subnet_cidr" {
  description = "Subnet CIDR block"
  type        = string
}

variable "region" {
  description = "Region"
  type        = string
}
