output "vpc_id" {
  description = "The ID of the VPC"
  value       = module.vpc.this_vpc_id
}

output "subnet_id" {
  description = "The ID of the public subnet"
  value       = module.vpc.this_subnet_id
}

output "subnet_id" {
  value = aws_subnet.this.id
}

output "vpc_id" {
  value = aws_vpc.this.id
}