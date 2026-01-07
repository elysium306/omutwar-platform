output "raw_bucket" {
  value = aws_s3_bucket.raw.id
}

output "processed_bucket" {
  value = aws_s3_bucket.processed.id
}

output "lambda_arn" {
  value = aws_lambda_function.etl.arn
}
