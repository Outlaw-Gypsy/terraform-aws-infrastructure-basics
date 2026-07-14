resource "aws_iam_user" "developer1" {
  name = "developer1"
}

resource "aws_iam_user" "developer2" {
  name = "developer2"
}

resource "aws_iam_user" "developer3" {
  name = "developer3"
}

resource "aws_s3_bucket" "development_bucket" {
  bucket = "eniola-terraform-tf-bucket-14072026"

  tags = {
    Environment = "Development"
    Owner       = "Eniola"
  }
}

resource "aws_s3_bucket_versioning" "development_bucket_versioning" {
  bucket = aws_s3_bucket.development_bucket.id

  versioning_configuration {
    status = "Enabled"
  }
}
