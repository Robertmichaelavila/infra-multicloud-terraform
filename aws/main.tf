module "network" {
  source      = "../modules/network"
  cloud       = "aws"
  vpc_name    = var.aws_vpc_name
  vpc_cidr    = var.aws_vpc_cidr
  subnet_name = "${var.aws_vpc_name}-subnet"
  subnet_cidr = var.aws_subnet_cidr
  region      = var.aws_region
}

resource "aws_security_group" "sg" {
  name        = "multicloud-aws-sg"
  description = "Security Group for MultiCloud AWS VM"
  vpc_id      = module.network.vpc_id

  ingress {
    description = "ICMP from GCP VPC"
    from_port   = -1
    to_port     = -1
    protocol    = "icmp"
    cidr_blocks = ["10.30.0.0/16"]
  }

  ingress {
    description = "SSH from anywhere"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "HTTP from GCP VPC"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["10.30.0.0/16"]
  }

  ingress {
    description = "HTTP 8080 from GCP VPC"
    from_port   = 8080
    to_port     = 8080
    protocol    = "tcp"
    cidr_blocks = ["10.30.0.0/16"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = { Name = "sg-multicloud-aws" }
}

module "vm" {
  source     = "../modules/vm"
  cloud      = "aws"
  vm_name    = var.aws_vm_name
  machine_type = var.aws_vm_instance_type
  subnet_id  = module.network.subnet_id
  security_group_ids = [aws_security_group.sg.id]
  ami_owner  = var.aws_ami_owner
  aws_key_name = var.aws_key_name
}
