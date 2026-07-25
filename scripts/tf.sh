#!/usr/bin/env bash
set -euo pipefail

# Terraform の AWS provider は aws login のキャッシュを直接読めないため、
# セッションを環境変数へ展開してから実行する。
unset AWS_ACCESS_KEY_ID AWS_SECRET_ACCESS_KEY AWS_SESSION_TOKEN AWS_SECURITY_TOKEN
export AWS_DEFAULT_REGION="${AWS_DEFAULT_REGION:-ap-northeast-1}"

if ! aws sts get-caller-identity >/dev/null 2>&1; then
  echo "AWS に未ログインです。先に: aws login" >&2
  exit 1
fi

eval "$(aws configure export-credentials --format env)"

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

case "${1:-}" in
  plan)
    shift
    terraform plan "$@"
    ;;
  apply)
    shift
    terraform apply "$@"
    ;;
  destroy)
    shift
    terraform destroy "$@"
    ;;
  output)
    shift
    terraform output "$@"
    ;;
  *)
    echo "Usage: $0 {plan|apply|destroy|output} [terraform args...]" >&2
    exit 1
    ;;
esac
