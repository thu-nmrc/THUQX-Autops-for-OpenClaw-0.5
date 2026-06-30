#!/bin/bash
# Twitter 运营入口 — 调用 CDP 脚本
# 用法: bash tweet.sh "tweet content" [url]
set -o pipefail

CONTENT="${1:?Error: tweet content required}"
BASE_URL="${2:-https://x.com}"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

python3 "$SCRIPT_DIR/cdp_tweet.py" "$CONTENT" --base-url "$BASE_URL" 2>&1
