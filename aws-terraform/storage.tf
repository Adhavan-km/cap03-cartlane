# Get AWS account details
data "aws_caller_identity" "current" {}

# Create KMS key
resource "aws_kms_key" "cartlane" {
  description             = "KMS key for CartLane S3 encryption"
  deletion_window_in_days = 7
  enable_key_rotation     = true
}

# Create KMS alias
resource "aws_kms_alias" "cartlane" {
  name          = "alias/cartlane-s3-key"
  target_key_id = aws_kms_key.cartlane.key_id
}

# Create private S3 bucket
resource "aws_s3_bucket" "cartlane" {
  bucket = "cartlane-storage-${data.aws_caller_identity.current.account_id}"

  tags = {
    Name = "cartlane-storage"
  }
}

# Block public access
resource "aws_s3_bucket_public_access_block" "cartlane" {
  bucket = aws_s3_bucket.cartlane.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# Enable versioning
resource "aws_s3_bucket_versioning" "cartlane" {
  bucket = aws_s3_bucket.cartlane.id

  versioning_configuration {
    status = "Enabled"
  }
}

# Enable KMS encryption
resource "aws_s3_bucket_server_side_encryption_configuration" "cartlane" {
  bucket = aws_s3_bucket.cartlane.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm     = "aws:kms"
      kms_master_key_id = aws_kms_key.cartlane.arn
    }

    bucket_key_enabled = true
  }
}
