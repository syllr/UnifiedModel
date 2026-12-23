#!/usr/bin/env bash
# 本机原生启动 unified-model API（替代 Docker Compose）。
# 优先使用 PATH 里的 go；macOS Homebrew 未 link go 时回退到 go@1.25。
set -euo pipefail
cd "$(dirname "$0")/.."

GO_BIN="$(command -v go || true)"
if [ -z "${GO_BIN}" ] && [ -x /opt/homebrew/opt/go@1.25/bin/go ]; then
  GO_BIN=/opt/homebrew/opt/go@1.25/bin/go
fi
if [ -z "${GO_BIN}" ]; then
  echo "未找到 Go 工具链（需要 go 1.22+）" >&2
  exit 1
fi

exec "${GO_BIN}" run ./cmd/umodel-server \
  --addr "${UMODEL_ADDR:-:8080}" \
  --data "${UMODEL_DATA_ROOT:-data}" \
  --graphstore "${UMODEL_GRAPHSTORE:-file.memory}"
