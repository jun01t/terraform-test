output "website_url" {
  description = "公開 URL"
  value       = local.use_custom_domain ? "https://${var.domain_name}" : "https://${aws_cloudfront_distribution.app.domain_name}"
}

output "cloudfront_domain_name" {
  description = "CloudFront ディストリビューションのドメイン"
  value       = aws_cloudfront_distribution.app.domain_name
}

output "cloudfront_distribution_id" {
  description = "CloudFront ディストリビューション ID（キャッシュ無効化などで使用）"
  value       = aws_cloudfront_distribution.app.id
}

output "s3_bucket_name" {
  description = "静的ファイルを配置する S3 バケット名"
  value       = aws_s3_bucket.app.id
}

output "s3_bucket_arn" {
  description = "S3 バケット ARN"
  value       = aws_s3_bucket.app.arn
}

output "acm_certificate_arn" {
  description = "ACM 証明書 ARN（独自ドメイン利用時のみ）"
  value       = local.use_custom_domain ? aws_acm_certificate.app[0].arn : null
}

output "hosted_zone_id" {
  description = "利用した Route53 ホストゾーン ID（独自ドメイン利用時のみ）"
  value       = local.use_custom_domain ? data.aws_route53_zone.main[0].zone_id : null
}
