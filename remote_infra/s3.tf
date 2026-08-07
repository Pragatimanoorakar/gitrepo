resource "aws_s3_bucket" "terra_bucket" {
    bucket = "aws_s3_terra_bucket"
 tags = {
    Name = "aws_s3_terra_bucket"
    Environment = "Dev"
 }
}