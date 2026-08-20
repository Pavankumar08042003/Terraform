resource "aws_instance" "ec2" {
  ami           = var.ami
  key_name      = var.key
  instance_type = var.type
  tags = {
    Name = "${var.vpc_name}-VM"
  }
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [var.sg_id]


}
