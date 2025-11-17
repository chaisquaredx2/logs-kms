output "key_id" {
  value       = aws_kms_key.this.key_id
  description = "Unique identifier of the CMK."
}

output "key_arn" {
  value       = aws_kms_key.this.arn
  description = "ARN of the CMK."
}

output "alias_arn" {
  value       = aws_kms_alias.this.arn
  description = "ARN of the alias associated with the CMK."
}
