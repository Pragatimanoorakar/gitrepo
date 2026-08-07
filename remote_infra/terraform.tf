terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  backend "aws_s3" {
    bucket = "aws_s3_terra_bucket"
    region = "us_west-1"
    key = "terraorm.tfstate"
    dynamodb_table = "Dynamodb_table"
  }
}