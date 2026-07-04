# 第一步：抖音数据采集

使用无头浏览器自动登录抖音创作者后台，采集核心数据并每日追加到本地。

## 数据采集字段

| 字段 | 说明 |
|------|------|
| 粉丝数 | 当前总粉丝数 |
| 关注数 | 当前关注数 |
| 获赞总数 | 累计获赞 |
| 作品总数 | 累计发布作品数 |
| 本周新增视频 | 本周发布的新视频数 |
| 累计变现 | 累计抖币/收入 |
| 近30天变现 | 近30天收入 |

## 安装

```bash
# 克隆数据采集工具
git clone https://github.com/david0513web3/douyin-data-scraper.git
cd douyin-data-scraper

# 一键安装（.venv + playwright + chromium + 生成配置）
./setup.sh

# 编辑配置
vim config.json   # 填写 client_name，可选开启飞书推送
```

### config.json 配置说明

```json
{
  "client_name": "你的抖音号名称",
  "data_dir": "data",                    // 数据存放目录
  "feishu": {
    "enabled": false,                    // true=推送飞书复盘文档
    "lark_profile": "default",           // lark-cli 身份
    "doc_id": "飞书文档 token"            // 飞书文档 ID
  }
}
```

## 登录

```bash
# 弹 Chrome 窗口，用目标抖音号 App 扫码登录创作者后台
./.venv/bin/python login.py
```

> 登录是一次性的，后续自动采集不需要再登录。

## 手动采集

```bash
./run.sh
```

会在 `data_dir` 下生成：
- `抖音数据复盘.md` — 累积复盘表，每天一行
- `history.jsonl` — 原始数据 JSON 行

## 每日自动采集（macOS）

```bash
# 每天早上 9:00 自动抓取
./install-cron.sh --config config.json --hour 9 --minute 0

# 卸载定时任务
./install-cron.sh --uninstall --config config.json
```

## 多账号管理

每个抖音号独立一份 config：

```bash
cp config.example.json accountA.json   # 编辑 accountA.json
cp config.example.json accountB.json   # 编辑 accountB.json
./.venv/bin/python login.py --config accountA.json
./.venv/bin/python run.sh --config accountA.json
```

## 产出物

运行后本地数据目录结构：

```
data/
├── 抖音数据复盘.md         # ← 人类可读的复盘表（供第二步使用）
└── history.jsonl          # ← 原始 JSON 数据（供脚本处理）
```

### 复盘表格式示例

```markdown
# 抖音数据复盘 - 清水湖

| 日期 | 粉丝 | 获赞 | 作品 | 本周新增视频 | 累计变现 |
|------|------|------|------|-------------|---------|
| 2026-07-03 | 1734 | 28500 | 164 | 7 | 44.49 |
| 2026-06-26 | 1717 | ... | 157 | 5 | 44.49 |
```

> ✅ 完成这一步后，进入 [第二步：Obsidian + 飞书复盘](../step-2-obsidian-feishu/README.md)
