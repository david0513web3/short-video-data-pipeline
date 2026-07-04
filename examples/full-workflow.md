# 完整流程示例：以「清水湖」为例

本文以一个真实案例展示整个管线如何运作。

## 背景

清水湖（David）有两个抖音账号：
- **聊 AI** — 96 个视频，927 粉丝，累计变现 15.25 元
- **要成长** — 68 个视频，807 粉丝，累计变现 29.24 元

参加姜胡说·聂风打卡社群（第5组），需要每周把数据填入社群飞书表格。

## 完整流程

### Step 1：数据采集

```bash
# 进入数据采集工具目录
cd douyin-data-scraper

# 配置账号A
cp config.example.json config-liao-ai.json
# 编辑：client_name="聊AI", 填好抖音号对应的信息
./.venv/bin/python login.py --config config-liao-ai.json   # 扫码登录抖音创作者后台
./run.sh --config config-liao-ai.json                       # 采集数据

# 配置账号B（第二个抖音号同理）
cp config.example.json config-yaochengzhang.json
# 编辑：client_name="要成长"
./.venv/bin/python login.py --config config-yaochengzhang.json
./run.sh --config config-yaochengzhang.json
```

### Step 2：数据汇总 + 飞书复盘

把两个账号的数据合并，生成飞书复盘文档：

```bash
# 汇总数据（手动计算或写脚本）
# 聊AI: 视频96, 粉丝927, 收入15.25
# 要成长: 视频68, 粉丝807, 收入29.24
# ─────────────────────────────
# 合计:  视频164, 粉丝1734, 收入44.49

# 创建飞书复盘文档
lark-cli docs +create --content '
<title>每周数据复盘 - 清水湖</title>
<p>数据时点：2026-07-03 09:00 / 18:01</p>
<h2>📊 累计总量</h2>
<table>
  <tr><td>视频发布总数</td><td>164</td></tr>
  <tr><td>粉丝总量</td><td>1734</td></tr>
  <tr><td>收入总和</td><td>44.49 元</td></tr>
</table>
<h2>📈 本周新增</h2>
<table>
  <tr><td>新增视频</td><td>7</td></tr>
  <tr><td>新增粉丝</td><td>17</td></tr>
  <tr><td>新增收入</td><td>0.00 元</td></tr>
</table>
<h2>📝 每日写点什么</h2>
<p>（本周写了...）</p>
' --as user
```

### Step 3：社群打卡填写

```bash
# 1. 找到自己在社群表格中的行号（138行）
lark-cli sheets +cells-search \
  --spreadsheet-token "IEDWsWjpghNVdnth8a9cBSpQntb" \
  --sheet-id "ZFSQ5q" \
  --find "清水湖"

# 2. 写入数据（7月第一周）
lark-cli sheets +cells-set \
  --spreadsheet-token "IEDWsWjpghNVdnth8a9cBSpQntb" \
  --sheet-id "ZFSQ5q" \
  --range "F138:H138" \
  --cells '[[{"value":7},{"value":1734},{"value":44.49}]]' \
  --as user

# 3. 验证
lark-cli sheets +csv-get \
  --spreadsheet-token "IEDWsWjpghNVdnth8a9cBSpQntb" \
  --sheet-id "ZFSQ5q" \
  --range "F138:H138"
```

## 产出物

| 产出 | 示例 |
|------|------|
| 抖音数据本地复盘表 | `data/抖音数据复盘.md` |
| Obsidian 每日日记 | `日记/2026-07-03.md` |
| 飞书复盘文档 | https://xxx.feishu.cn/docx/xxx |
| 社群打卡表格已填写 | 成员飞书记录表 → 5组 → 清水湖 ✅ |

## 用时参考

| 步骤 | 首次耗时 | 后续每次耗时 |
|:----:|:--------:|:------------:|
| 安装配置 | 30分钟 | — |
| 抖音登录 | 5分钟（一次性） | — |
| 每日自动采集 | 自动执行 | 自动执行 |
| 每周汇总打卡 | — | 5分钟 |
