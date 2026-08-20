output "vpc_id" {
  value = aws_vpc.prod-vpc.id

}
output "subnetids" {
  value = aws_subnet.public-subnets[0].id

}
