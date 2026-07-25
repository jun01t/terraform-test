locals {
  use_custom_domain = var.domain_name != ""

  # 未指定時は domain_name 自身をホストゾーンとする（apex 向け）。
  # サブドメイン公開時は hosted_zone_name を明示すること。
  hosted_zone_name = var.hosted_zone_name != "" ? var.hosted_zone_name : var.domain_name

  # apex ドメインかどうか（example.com か app.example.com か）
  is_apex = local.use_custom_domain && var.domain_name == local.hosted_zone_name

  alternate_domain_names = var.enable_www_redirect && local.is_apex ? ["www.${var.domain_name}"] : []

  all_domain_names = local.use_custom_domain ? concat([var.domain_name], local.alternate_domain_names) : []

  s3_origin_id = "s3-${var.project_name}"
}
