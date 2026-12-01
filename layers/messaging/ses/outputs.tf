
output "ses_domain" {
  value = module.ses.ses_domain
}

output "ses_domain_arn" {
  value = module.ses.ses_domain_arn
}

output "mail_from_domain" {
  value = module.ses.mail_from_domain
}

output "sender_email" {
  value = module.ses.sender_email
}

output "notification_service_policy_arn" {
  value = module.ses.notification_service_policy_arn
}
