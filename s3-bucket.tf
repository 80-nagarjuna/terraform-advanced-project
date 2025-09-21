resource "random_pet" "bucket_suffix" {
  length = 2
}

resource "aws_s3_bucket" "data_bucket" {
  bucket = "advanced-tf-project-${var.environment}-primary-${random_pet.bucket_suffix.id}"

  lifecycle {
    prevent_destroy = true
  }

  tags = {
    Name = "DataBucket-Primary"
    Env  = var.environment
  }
}

resource "aws_s3_bucket" "secondary_bucket" {
  provider = aws.secondary
  bucket   = "advanced-tf-project-${var.environment}-secondary-${random_pet.bucket_suffix.id}"

  tags = {
    Name = "DataBucket-Secondary"
    Env  = var.environment
  }
}
