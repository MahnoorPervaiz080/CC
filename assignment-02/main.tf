data "aws_ami" "al2023" {
  most_recent = true
  owners      = ["amazon"]
  filter {
    name   = "name"
    values = ["al2023-ami-2023*-x86_64"]
  }
}

resource "aws_key_pair" "deployer" {
  key_name   = "cc-assignment02-key"
  public_key = file("~/.ssh/cc-assignment-key.pub")
}

resource "aws_vpc" "main" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_hostnames = true
  tags = {
    Name = "cc-assign02-vpc"
  }
}

module "subnet" {
  source            = "./modules/subnet"
  vpc_id            = aws_vpc.main.id
  subnet_cidr       = "10.0.1.0/24"
  availability_zone = "ap-southeast-1a"
  env_prefix        = "cc-assign02"
  default_rtb_id    = aws_vpc.main.default_route_table_id
}

module "security" {
  source     = "./modules/security"
  vpc_id     = aws_vpc.main.id
  env_prefix = "cc-assign02"
}

module "nginx_proxy" {
  source        = "./modules/webserver"
  name          = "cc-assign02-nginx"
  ami_id        = data.aws_ami.al2023.id
  instance_type = "t3.micro"
  subnet_id     = module.subnet.subnet_id
  sg_id         = module.security.nginx_sg_id
  key_name      = aws_key_pair.deployer.key_name
  user_data     = file("${path.module}/scripts/nginx-userdata.sh")
}

module "backend_1" {
  source        = "./modules/webserver"
  name          = "cc-assign02-backend-1"
  ami_id        = data.aws_ami.al2023.id
  instance_type = "t3.micro"
  subnet_id     = module.subnet.subnet_id
  sg_id         = module.security.backend_sg_id
  key_name      = aws_key_pair.deployer.key_name
  user_data     = file("${path.module}/scripts/apache-userdata.sh")
}

module "backend_2" {
  source        = "./modules/webserver"
  name          = "cc-assign02-backend-2"
  ami_id        = data.aws_ami.al2023.id
  instance_type = "t3.micro"
  subnet_id     = module.subnet.subnet_id
  sg_id         = module.security.backend_sg_id
  key_name      = aws_key_pair.deployer.key_name
  user_data     = file("${path.module}/scripts/apache-userdata.sh")
}

output "nginx_public_ip" { value = module.nginx_proxy.public_ip }
output "backend_1_private_ip" { value = module.backend_1.private_ip }
output "backend_2_private_ip" { value = module.backend_2.private_ip }
output "backend_1_id" { value = module.backend_1.instance_id }
output "backend_2_id" { value = module.backend_2.instance_id }
