# Terraform 静的サイト公開（S3 + CloudFront + Route53）

Terraform に慣れることを目的に、S3 + CloudFront + Route53 による静的サイト公開をゼロから構築した検証用リポジトリです。

S3 に静的ファイルを置き、CloudFront 経由で HTTPS 公開し、必要に応じて Route53 で独自ドメインを割り当てます。

## 構成

| リソース | 役割 |
|---|---|
| S3 | 静的コンテンツ保管（非公開、OAC 経由のみ） |
| ACM (`us-east-1`) | CloudFront 用 TLS 証明書 |
| CloudFront | CDN + HTTPS |
| Route53 | DNS（A/AAAA エイリアス） |

## 前提

1. AWS CLI / Terraform が使えること
2. Route53 に公開ホストゾーンがあること（例: `example.com`）
3. ドメインのネームサーバがそのホストゾーンを向いていること

## 使い方

```bash
cp terraform.tfvars.example terraform.tfvars
# 独自ドメインを使う場合は domain_name / hosted_zone_name を編集
# 空のままだと CloudFront デフォルトドメインで公開

aws login
terraform init
./scripts/tf.sh plan
./scripts/tf.sh apply
```

`aws login` のセッションは Terraform が直接読めないため、`./scripts/tf.sh` 経由で実行してください。

適用後:

```bash
./scripts/tf.sh output website_url
```

## コンテンツ更新

`app/` を編集してから `terraform apply` するか、直接 S3 に同期します。

```bash
aws s3 sync ./app s3://$(terraform output -raw s3_bucket_name) --delete
aws cloudfront create-invalidation \
  --distribution-id $(terraform output -raw cloudfront_distribution_id) \
  --paths "/*"
```

## 削除

```bash
terraform destroy
```

`force_destroy = true` のため、バケット内オブジェクトも含めて削除されます。
