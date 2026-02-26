resource "aws_s3_bucket" "s3" {
  bucket = "p090-test-bucket"

  tags = {
    Name = "my bucket"
  }
}

resource "aws_s3_bucket_public_access_block" "block" {
  bucket = aws_s3_bucket.s3.id

  block_public_policy     = true
  block_public_acls       = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
