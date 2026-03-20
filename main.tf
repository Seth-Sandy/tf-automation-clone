terraform {
  required_providers {
    aws = { source = "hashicorp/aws", version = "~> 5.0" }
  }
  backend "s3" {
    bucket = "my-tf-state-stockholm-123" # Must match the bucket you created
    key    = "state/terraform.tfstate"
    region = "eu-north-1"
  }
}

provider "aws" { region = "eu-north-1" }

resource "aws_instance" "cloned_ec2" {
  ami           = "ami-080254318c2d8932f"
  instance_type = "t3.micro"
  tags          = { Name = "Automated-EC2-Clone" }
}
