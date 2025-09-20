# variables.tf

# EC2 Variables
variable "ami" {
  description = "AMI ID for the EC2 instance"
  type        = string
}

variable "instance_type" {
  description = "The EC2 instance type"
  type        = string
}

variable "key_name" {
  description = "SSH key for EC2 instance"
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID for EC2 instance"
  type        = string
}

variable "sg_ids" {
  description = "Security Group IDs for EC2 instance"
  type        = list(string)
}

variable "user_data_script" {
  description = "Path to EC2 user_data script"
  type        = string
}

variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
}
