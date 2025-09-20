# resource "aws_instance" "this" {
#   ami                         = "ami-0360c520857e3138f"
#   instance_type               = "t2.medium"
#   key_name                    = var.key_name
#   subnet_id                   = var.subnet_id
#   vpc_security_group_ids      = [var.sg_id]
#   associate_public_ip_address = true

#   # Call external bootstrap script
#   user_data = file("${path.module}/../../scripts/setup.sh")

#   root_block_device {
#     volume_size = 30
#     volume_type = "gp2"
#   }

#   tags = { Name = "docker-minikube" }
# }
resource "aws_instance" "this" {
  ami                         = var.ami
  instance_type               = var.instance_type
  key_name                    = var.key_name
  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = var.sg_ids
  associate_public_ip_address = true
  user_data                   = file(var.user_data_script)

  root_block_device {
    volume_size = 30
    volume_type = "gp2"
  }

  tags = var.tags
}

