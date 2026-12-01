
output "ses_domain" {
  description = "SES verified sending domain"
  value       = aws_ses_domain_identity.this.domain
}

output "ses_domain_arn" {
  description = "SES domain identity ARN"
  value       = aws_ses_domain_identity.this.arn
}

output "ses_verification_status" {
  description = "SES domain identity verification status"
  value       = aws_ses_domain_identity_verification.this.id
}

output "mail_from_domain" {
  description = "Custom MAIL FROM domain"
  value       = "${var.mail_from_subdomain}.${var.domain}"
}

output "notification_service_policy_arn" {
  description = "IAM policy ARN for Notification Service email sending"
  value       = aws_iam_policy.notification_service.arn
}

output "notification_service_policy_name" {
  description = "IAM policy name for Notification Service email sending"
  value       = aws_iam_policy.notification_service.name
}

output "sender_email" {
  description = "Suggested sender email address"
  value       = "no-reply@${var.domain}"
}
