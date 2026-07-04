#!/bin/bash
# ============================================================
# 飞书打卡表格写入脚本
# 使用方式：
#   1. 编辑下方配置
#   2. bash feishu-sheet-write.sh
# ============================================================

set -euo pipefail

# ====== ↓↓↓ 修改以下配置 ↓↓↓ ======

# 飞书文档/表格信息
DOC_URL="https://ocnu5rpdo1sr.feishu.cn/docx/YOUR_DOC_ID"
SHEET_TOKEN="YOUR_SHEET_TOKEN"      # 嵌入表格的 token
SHEET_ID="YOUR_SHEET_ID"            # 工作表 ID

# 目标行（你的名字所在行）
TARGET_ROW=138
# 列映射（默认：F=视频数量, G=粉丝, H=收入）
VIDEO_COL="F"
FANS_COL="G"
INCOME_COL="H"

# 数据
VIDEO_COUNT=7       # 本周新增视频数
FANS_COUNT=1734     # 累计粉丝总数
INCOME=44.49        # 收入总和

# ====== ↑↑↑ 配置结束 ↑↑↑ ======

echo "🔍 验证 lark-cli 认证..."
lark-cli auth status --verify > /dev/null 2>&1 || {
  echo "❌ lark-cli 未认证，请先执行 lark-cli auth login"
  exit 1
}

echo "📋 写入数据到第 ${TARGET_ROW} 行..."
lark-cli sheets +cells-set \
  --spreadsheet-token "${SHEET_TOKEN}" \
  --sheet-id "${SHEET_ID}" \
  --range "${VIDEO_COL}${TARGET_ROW}:${INCOME_COL}${TARGET_ROW}" \
  --cells "[[{\"value\":${VIDEO_COUNT}},{\"value\":${FANS_COUNT}},{\"value\":${INCOME}}]]" \
  --as user

echo "✅ 写入完成！验证中..."
lark-cli sheets +csv-get \
  --spreadsheet-token "${SHEET_TOKEN}" \
  --sheet-id "${SHEET_ID}" \
  --range "${VIDEO_COL}${TARGET_ROW}:${INCOME_COL}${TARGET_ROW}" \
  --as user | grep "row=${TARGET_ROW}"

echo "✅ 打卡完成！"
