variable "name" {}
variable "ami_id" {}
variable "instance_type" {}
variable "subnet_id" {}
variable "sg_id" {}
variable "key_name" {}
variable "user_data" {}

resource "aws_instance" "this" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = [var.sg_id]
  key_name                    = var.key_name
  user_data                   = var.user_data
  associate_public_ip_address = true

  metadata_options {
    http_tokens   = "required" # Enforces IMDSv2
    http_endpoint = "enabled"
  }

  tags = {
    Name = var.name
  }
}

output "public_ip" { value = aws_instance.this.public_ip }
output "private_ip" { value = aws_instance.this.private_ip }
output "instance_id" { value = aws_instance.this.id }
