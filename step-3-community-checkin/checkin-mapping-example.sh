#!/bin/bash
# ============================================================
# 社群打卡映射示例
# ============================================================
# 不同社群可能有不同的打卡表格结构和字段名称。
# 此脚本展示如何根据不同社群配置不同的列映射。
# ============================================================

set -euo pipefail

# ====== 社群打卡配置 ======
# 下方的配置分别对应不同的社群/打卡场景
# 使用时取消注释并修改变量即可

# ===== 场景1: 聂风打卡社群 =====
# 表格结构: 成员微信名 | 视频数量(F) | 粉丝总数(G) | 变现金额(H)
COMMUNITY_NAME="聂风打卡社群"
SHEET_TOKEN="IEDWsWjpghNVdnth8a9cBSpQntb"
SHEET_ID="ZFSQ5q"
MEMBER_NAME="清水湖"
VIDEO_COL="F"       # 视频数量
FANS_COL="G"        # 粉丝总数
INCOME_COL="H"      # 变现金额
TARGET_ROW="138"    # 从 cells-search 获取

# 数据
VIDEO_COUNT=7
FANS_COUNT=1734
INCOME=44.49

echo "填写到: ${COMMUNITY_NAME}"
echo "成员: ${MEMBER_NAME} (第 ${TARGET_ROW} 行)"
echo "数据: 视频=${VIDEO_COUNT}, 粉丝=${FANS_COUNT}, 收入=${INCOME}"

# 写入
lark-cli sheets +cells-set \
  --spreadsheet-token "${SHEET_TOKEN}" \
  --sheet-id "${SHEET_ID}" \
  --range "${VIDEO_COL}${TARGET_ROW}:${INCOME_COL}${TARGET_ROW}" \
  --cells "[[{\"value\":${VIDEO_COUNT}},{\"value\":${FANS_COUNT}},{\"value\":${INCOME}}]]" \
  --as user

echo "✅ ${COMMUNITY_NAME} 打卡完成！"

# ===== 场景2: 其他社群 =====
# 如需新增社群，按以下格式添加：
#
# COMMUNITY_NAME="XX打卡社群"
# SHEET_TOKEN="其他表格token"
# SHEET_ID="其他工作表ID"
# ... 填入对应的列映射和数据
