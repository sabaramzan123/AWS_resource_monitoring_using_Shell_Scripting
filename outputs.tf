output "ec2_instance_id" {
  value = aws_instance.ec2.id
}

output "s3_bucket" {
  value = aws_s3_bucket.bucket.bucket
}


output "sns_topic" {
  value = aws_sns_topic.alerts.arn
}
