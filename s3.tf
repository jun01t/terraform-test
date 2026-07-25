resource "aws_s3_bucket" "app" {
  bucket_prefix = "${var.project_name}-"
  force_destroy = true
}

resource "aws_s3_bucket_ownership_controls" "app" {
  bucket = aws_s3_bucket.app.id

  rule {
    object_ownership = "BucketOwnerEnforced"
  }
}

resource "aws_s3_bucket_public_access_block" "app" {
  bucket = aws_s3_bucket.app.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_versioning" "app" {
  bucket = aws_s3_bucket.app.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "app" {
  bucket = aws_s3_bucket.app.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

# CloudFront OAC 経由のみアクセス許可
resource "aws_s3_bucket_policy" "app" {
  bucket = aws_s3_bucket.app.id
  policy = data.aws_iam_policy_document.s3_cloudfront_access.json

  depends_on = [aws_s3_bucket_public_access_block.app]
}

data "aws_iam_policy_document" "s3_cloudfront_access" {
  statement {
    sid    = "AllowCloudFrontServicePrincipal"
    effect = "Allow"

    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }

    actions   = ["s3:GetObject"]
    resources = ["${aws_s3_bucket.app.arn}/*"]

    condition {
      test     = "StringEquals"
      variable = "AWS:SourceArn"
      values   = [aws_cloudfront_distribution.app.arn]
    }
  }
}

# サンプル静的ファイルをアップロード
resource "aws_s3_object" "index" {
  bucket       = aws_s3_bucket.app.id
  key          = "index.html"
  source       = "${path.module}/app/index.html"
  content_type = "text/html"
  etag         = filemd5("${path.module}/app/index.html")
}

resource "aws_s3_object" "error" {
  bucket       = aws_s3_bucket.app.id
  key          = "error.html"
  source       = "${path.module}/app/error.html"
  content_type = "text/html"
  etag         = filemd5("${path.module}/app/error.html")
}

resource "aws_s3_object" "styles" {
  bucket       = aws_s3_bucket.app.id
  key          = "styles.css"
  source       = "${path.module}/app/styles.css"
  content_type = "text/css"
  etag         = filemd5("${path.module}/app/styles.css")
}
