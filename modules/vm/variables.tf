variable "cloud" {
  description = "Cloud provider: gcp or aws"
  type        = string
}

variable "vm_name" {
  description = "VM name"
  type        = string
}

variable "machine_type" {
  description = "VM machine type"
  type        = string
}

variable "zone" {
  description = "Zone (GCP only)"
  type        = string
  default     = null
}

variable "vm_image" {
  description = "VM image (GCP only)"
  type        = string
  default     = null
}

variable "disk_size" {
  description = "Boot disk size in GB (GCP only)"
  type        = number
  default     = 10
}

variable "subnet_id" {
  description = "Subnet ID"
  type        = string
}

variable "ssh_public_key" {
  description = "SSH public key metadata (GCP only)"
  type        = string
  default     = null
}

variable "tags" {
  description = "Network tags (GCP only)"
  type        = list(string)
  default     = []
}

variable "service_account_scopes" {
  description = "Service account scopes (GCP only)"
  type        = list(string)
  default     = []
}

variable "security_group_ids" {
  description = "Security group IDs (AWS only)"
  type        = list(string)
  default     = []
}

variable "ami_owner" {
  description = "AMI owner ID (AWS only)"
  type        = string
  default     = "099720109477"
}

variable "aws_key_name" {
  description = "Nome da Key Pair da AWS"
  type        = string
  default     = null
}