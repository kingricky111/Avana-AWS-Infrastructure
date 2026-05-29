output "table_name" {
  value = aws_dynamodb_table.profiles.name
}

output "table_arn" {
  value = aws_dynamodb_table.profiles.arn
}