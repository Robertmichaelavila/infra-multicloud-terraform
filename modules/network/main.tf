resource "google_compute_network" "vpc" {
  count                   = var.cloud == "gcp" ? 1 : 0
  name                    = var.vpc_name
  auto_create_subnetworks = false
  routing_mode            = "REGIONAL"
}

resource "google_compute_subnetwork" "subnet" {
  count         = var.cloud == "gcp" ? 1 : 0
  name          = var.subnet_name
  network       = var.cloud == "gcp" ? google_compute_network.vpc[0].id : ""
  region        = var.region
  ip_cidr_range = var.subnet_cidr
}

resource "aws_vpc" "vpc" {
  count                = var.cloud == "aws" ? 1 : 0
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = { Name = var.vpc_name }
}

resource "aws_subnet" "subnet" {
  count             = var.cloud == "aws" ? 1 : 0
  vpc_id            = var.cloud == "aws" ? aws_vpc.vpc[0].id : ""
  cidr_block        = var.subnet_cidr
  availability_zone = "${var.region}a"

  tags = { Name = var.subnet_name }
}

resource "aws_internet_gateway" "igw" {
  count  = var.cloud == "aws" ? 1 : 0
  vpc_id = var.cloud == "aws" ? aws_vpc.vpc[0].id : ""

  tags = { Name = "igw-${var.vpc_name}" }
}

resource "aws_route_table" "public" {
  count  = var.cloud == "aws" ? 1 : 0
  vpc_id = var.cloud == "aws" ? aws_vpc.vpc[0].id : ""

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw[0].id
  }

  tags = { Name = "rtb-public-${var.vpc_name}" }
}

resource "aws_route_table_association" "public" {
  count          = var.cloud == "aws" ? 1 : 0
  subnet_id      = aws_subnet.subnet[0].id
  route_table_id = aws_route_table.public[0].id
}
