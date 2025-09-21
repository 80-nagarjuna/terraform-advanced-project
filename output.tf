output "primary_bucket_name" {
  value = aws_s3_bucket.data_bucket.bucket
}

output "secondary_bucket_name" {
  value = aws_s3_bucket.secondary_bucket.bucket
}

output "web_instance_ids" {
  value = aws_instance.web[*].id
}
