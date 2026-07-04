#!/bin/bash
# ============================================================
# 飞书认证助手 - 一键完成 lark-cli 授权
# ============================================================
# 首次使用前运行此脚本完成飞书认证。
# 如果已有部分权限，运行后会增量补充缺失的权限。
# ============================================================

set -euo pipefail

echo "🔍 检查 lark-cli..."
if ! command -v lark-cli &> /dev/null; then
  echo "❌ 未找到 lark-cli，请先安装：https://open.feishu.cn/document/tools/cli"
  echo "   或 brew install lark-cli"
  exit 1
fi

echo "🔑 检查当前认证状态..."
lark-cli auth status --verify && echo "✅ 已认证" || echo "⚠️  需要认证"

echo ""
echo "📋 需要的权限列表："
echo "  - docx:document:readonly      (读取飞书文档)"
echo "  - docx:document:write_only     (创建/编辑飞书文档)"
echo "  - sheets:spreadsheet:read      (读取电子表格)"
echo "  - sheets:spreadsheet:write_only (写入电子表格)"
echo "  - drive:drive.metadata:readonly (查询文件信息)"
echo "  - docs:permission.member:apply (申请编辑权限)"
echo ""

# 一次性授权全部域（推荐）
echo "🌐 正在发起认证..."
echo "请用飞书 App 扫码完成授权"
echo ""

lark-cli auth login --domain all --no-wait --json

echo ""
echo "💡 扫码完成后，运行 lark-cli auth login --device-code <上面返回的code> 完成认证"
echo "   或直接运行: lark-cli auth status --verify 检查认证状态"
