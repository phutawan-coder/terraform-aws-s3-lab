provider "aws" {
  profile = "terraform"
  region = "ap-southeast-2"
}

module "network" {
  source = "../../modules/network/" 
}

module "iam" {
  source = "../../modules/iam/" 
}

module "s3" {
  source = "../../modules/s3/" 
}
