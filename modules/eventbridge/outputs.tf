output "event_bus_name" {
  value = aws_cloudwatch_event_bus.this.name
}

output "event_bus_arn" {
  value = aws_cloudwatch_event_bus.this.arn
}

output "verification_success_rule_arn" {
  value = aws_cloudwatch_event_rule.verification_success.arn
}

output "verification_failed_rule_arn" {
  value = aws_cloudwatch_event_rule.verification_failed.arn
}