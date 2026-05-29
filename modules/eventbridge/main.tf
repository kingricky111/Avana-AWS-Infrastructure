resource "aws_cloudwatch_event_bus" "this" {
  name = var.event_bus_name
}

resource "aws_cloudwatch_event_rule" "verification_success" {
  name           = "${var.event_bus_name}-verification-success"
  event_bus_name = aws_cloudwatch_event_bus.this.name

  event_pattern = jsonencode({
    source      = ["avana.verification"]
    detail-type = ["UserVerificationSucceeded"]
  })
}

resource "aws_cloudwatch_event_rule" "verification_failed" {
  name           = "${var.event_bus_name}-verification-failed"
  event_bus_name = aws_cloudwatch_event_bus.this.name

  event_pattern = jsonencode({
    source      = ["avana.verification"]
    detail-type = ["UserVerificationFailed"]
  })
}

resource "aws_cloudwatch_event_target" "success_target" {
  rule           = aws_cloudwatch_event_rule.verification_success.name
  event_bus_name = aws_cloudwatch_event_bus.this.name
  target_id      = "verification-success-notification"
  arn            = var.notification_lambda_arn
}

resource "aws_cloudwatch_event_target" "failed_target" {
  rule           = aws_cloudwatch_event_rule.verification_failed.name
  event_bus_name = aws_cloudwatch_event_bus.this.name
  target_id      = "verification-failed-notification"
  arn            = var.notification_lambda_arn
}