variable "availability_zone" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "us-east-1"
}
variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
#   default     = "10.0.0.0/16"
}

variable "vpc_name" {
  description = "Name tag for VPC"
  type        = string
#   default     = "my-vpc"
}

variable "subnet_cidr" {
  description = "CIDR block for the subnet"
  type        = string
#   default     = "10.0.1.0/24"
}

variable "igw_name" {
  description = "Name tag for igw_name"
  type        = string
#   default     = "my-vpc"
}

variable "subnet_name" {
  description = "Name tag for subnet_name"
  type        = string
#   default     = "my-vpc"
}

variable "rt_name" {
  description = "Name tag for rt_name"
  type        = string
#   default     = "my-vpc"
}
variable "cidr_block" {
  description = "Name tag for cidr_block"
  type        = string
#   default     = "my-vpc"
}
