resource "random_id" "suffix" {
  byte_length = 4
}

locals {
  bucket_name = var.bucket_name != "" ? var.bucket_name : "tf-bucket-${random_id.suffix.hex}"
}

# --------------------------------------
# S3 Bucket
# --------------------------------------
resource "aws_s3_bucket" "bucket" {
  bucket = local.bucket_name

  tags = {
    Name = local.bucket_name
  }
}

# --------------------------------------
# NEW: Versioning must be a separate resource
# --------------------------------------
resource "aws_s3_bucket_versioning" "versioning" {
  bucket = aws_s3_bucket.bucket.id

  versioning_configuration {
    status = "Enabled"
  }
}

# --------------------------------------
# Block all public access
# --------------------------------------
resource "aws_s3_bucket_public_access_block" "public_access" {
  bucket                  = aws_s3_bucket.bucket.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
