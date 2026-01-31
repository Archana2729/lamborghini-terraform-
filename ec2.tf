resource "aws_instance" "webserver" {
  ami           = var.ami
  instance_type = var.instancetype
  key_name      = var.keypair
  tags = {
    Name = var.tags
    env  = "Prod"
  }
  security_groups = ["Lamborghini-Linux"]
}