
module "compute" {
  source    = "git::git@github.com:Pavankumar08042003/Terraform.git//code/compute?ref=v1.0.0"
  vpc_name  = "DEV"
  ami       = "ami-0c8dc555a7e1ca7a3"
  type      = "t3.micro"
  key       = "pavan"
  subnet_id = module.network.subnetids
  sg_id     = module.sg.sg-id
}


module "network" {
  source          = "git::git@github.com:Pavankumar08042003/Terraform.git//code/network?ref=v1.0.0"
  cidr            = "10.0.0.0/16"
  vpc_name        = "DEV"
  public-subnets  = ["10.0.0.0/24", "10.0.1.0/24", "10.0.2.0/24"]
  private-subnets = ["10.0.10.0/24", "10.0.20.0/24", "10.0.30.0/24"]
  azs             = ["ap-south-2a", "ap-south-2b", "ap-south-2c"]
  intgw           = "internetgateway"


}

module "sg" {
  source  = "git::git@github.com:Pavankumar08042003/Terraform.git//code/sg?ref=v1.0.0"
  sg-name = "Allow-SSh"
  vpc_id  = module.network.vpc_id

}
