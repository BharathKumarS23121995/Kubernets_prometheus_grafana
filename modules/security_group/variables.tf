variable "vpc_id" {
  description = "The ID of the VPC where resources will be created"
  type        = string
}
variable "sg_name" {
  description = "Name of the security group"
  type        = string
}

variable "sg_description" {
  description = "Description of the security group"
  type        = string
}
variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
}