resource "aws_security_group" "allow" {
  name   = var.sg-name
  vpc_id = var.vpc_id
  tags = {
    Name = var.sg-name
  }
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["${chomp(data.http.myip.response_body)}/32"]

  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]

  }

}

data "http" "myip" {
  url = "https://checkip.amazonaws.com/"
}
