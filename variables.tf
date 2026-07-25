variable "aws_region" {
  description = "メインで使用する AWS リージョン（S3 など）"
  type        = string
  default     = "ap-northeast-1"
}

variable "project_name" {
  description = "リソース名のプレフィックス"
  type        = string
  default     = "simple-app"
}

variable "domain_name" {
  description = "公開する独自ドメイン（空なら CloudFront デフォルトドメインで公開）"
  type        = string
  default     = ""
}

variable "hosted_zone_name" {
  description = "Route53 ホストゾーンのルートドメイン（例: example.com）。未指定時は domain_name を使用"
  type        = string
  default     = ""
}

variable "price_class" {
  description = "CloudFront の価格クラス"
  type        = string
  default     = "PriceClass_200"
}

variable "enable_www_redirect" {
  description = "www サブドメインも CloudFront に向けるか（独自ドメイン利用時のみ）"
  type        = bool
  default     = false
}
