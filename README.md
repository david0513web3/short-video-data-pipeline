# 短视频打卡数据管线

**抖音数据采集 → Obsidian 复盘 → 飞书打卡填写**

完整的自动化管线，从抖音账号数据采集到社群打卡表格填写，全流程打通。

## 管线总览

```
┌─────────────────────────────────────────────────────────┐
│                  短视频打卡数据管线                         │
├─────────────┬─────────────────┬──────────────────────────┤
│  第一步      │  第二步          │  第三步                  │
│  数据采集    │  数据沉淀 & 复盘   │  社群打卡                │
├─────────────┼─────────────────┼──────────────────────────┤
│  抖音创作者   │  Obsidian 每日    │  第三方社群表格统计 + 填写 │
│  后台自动抓数  │  记录 + 飞书复盘   │                          │
│             │  文档自动生成      │                          │
├─────────────┼─────────────────┼──────────────────────────┤
│  每天自动     │  每天自动         │  每周手动/自动触发         │
│  9:00 执行   │  抓数后执行       │                          │
└─────────────┴─────────────────┴──────────────────────────┘
```

## 目录结构

```
short-video-data-pipeline/
├── README.md                        # 本文件 - 管线总说明
├── step-1-douyin-scraper/           # 第一步：抖音数据采集
│   └── README.md                    # 采集工具安装与使用
├── step-2-obsidian-feishu/          # 第二步：Obsidian + 飞书复盘
│   ├── README.md                    # 复盘文档生成说明
│   ├── obsidian-template.md         # Obsidian 每日复盘模板
│   └── feishu-review-template.xml   # 飞书复盘文档 XML 模板
├── step-3-community-checkin/        # 第三步：社群打卡填写
│   ├── README.md                    # 打卡表格填写说明
│   ├── feishu-sheet-write.sh        # 飞书表格写入脚本
│   └── checkin-mapping-example.sh   # 社群打卡映射示例
├── examples/                        # 完整流程示例
│   └── full-workflow.md             # 一个完整的操作示例
└── tools/                           # 公用工具
    ├── lark-auth.sh                 # 飞书认证脚本
    └── requirements.txt             # Python 依赖
```

## 快速开始

### 前置条件

- macOS 系统（第一步用到 launchd 定时任务）
- Python 3.9+
- 抖音创作者后台账号
- 飞书账号（用于第二步、第三步）
- 已安装 `lark-cli`（飞书命令行工具）

### 安装 `lark-cli`

```bash
# 从飞书开放平台下载安装：https://open.feishu.cn/document/tools/cli
# 安装后完成用户认证
lark-cli auth login --domain all --no-wait --json
# 扫码授权全部权限
```

### 分步指南

| 步骤 | 说明 | 操作文档 |
|:----:|------|----------|
| 1 | 部署抖音数据采集工具 | [step-1-douyin-scraper/README.md](step-1-douyin-scraper/README.md) |
| 2 | 配置 Obsidian 记录 + 飞书复盘文档 | [step-2-obsidian-feishu/README.md](step-2-obsidian-feishu/README.md) |
| 3 | 配置社群打卡表格填写 | [step-3-community-checkin/README.md](step-3-community-checkin/README.md) |

### ⭐ 一键全流程（推荐）

下载本仓库后，从第三步的配置示例复制修改，运行示例即可看到完整效果。

---

> 💡 本管线由 **清水湖（David）** 设计并实践，开源给社群小伙伴使用。
> GitHub: [github.com/david0513web3/short-video-data-pipeline](https://github.com/david0513web3/short-video-data-pipeline)
