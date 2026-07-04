# 第二步：Obsidian + 飞书复盘

将抖音采集数据同步到 Obsidian 每日笔记，同时生成飞书复盘文档。

## 管线位置

```
第一步(数据采集) → 第二步(Obsidian 记录 + 飞书复盘) → 第三步(社群打卡)
```

## 产出物

| 产出 | 用途 |
|------|------|
| Obsidian 每日笔记 | 个人长期复盘使用 |
| 飞书复盘文档 | 分享给社群/团队，方便协作查看 |

## A. Obsidian 每日复盘

### 模板

在 Obsidian 中新建一个日记模板，参考 [`obsidian-template.md`](obsidian-template.md)：

```markdown
# 每日复盘 - {{date}}

## 📊 抖音数据
- 粉丝：{{fans_count}}
- 获赞：{{likes_count}}
- 作品：{{video_count}}
- 本周新增：{{weekly_new_videos}}

## 🎯 今日思考
<!-- 写下今天的收获和反思 -->

## 📝 明日计划
<!-- 明天要做什么 -->
```

### 自动追加

使用第一步产出的 `data/抖音数据复盘.md`，写一个简单的脚本追加到 Obsidian：

```bash
# 从复盘表提取最新一行数据，追加到 Obsidian 日记
python3 << 'EOF'
import re

# 读取复盘表最后一行
with open("data/抖音数据复盘.md") as f:
    lines = f.readlines()
last_line = lines[-1].strip()
# 格式：| 2026-07-03 | 1734 | 28500 | 164 | 7 | 44.49 |

# 写入 Obsidian 日记（路径根据你的 Obsidian 库调整）
obsidian_path = os.path.expanduser("~/Documents/Obsidian/日记/2026-07-03.md")
content = f"""# 每日复盘

## 📊 抖音数据
- 粉丝：{fields[1]}
- 获赞：{fields[2]}
- 作品数：{fields[3]}
- 本周新增：{fields[4]}

"""
with open(obsidian_path, "w") as f:
    f.write(content)
EOF
```

> 💡 **进阶：** 配置 `lark-cli` 定时拉取飞书文档更新，再同步到 Obsidian，实现双向同步。

## B. 飞书复盘文档

把每周数据汇总生成一份飞书文档，方便分享。

### 前置条件

```bash
# 确保已安装 lark-cli 并完成认证
lark-cli auth status --verify
```

### 创建复盘文档

```bash
# 创建飞书文档
lark-cli docs +create --content '
<title>每周数据复盘 - 清水湖</title>
<p>数据时点：2026-07-03</p>
<callout emoji="📊">
  <p><strong>累计总量</strong></p>
  <p>视频发布总数：164（聊 AI 96 + 要成长 68）</p>
  <p>粉丝总量：1734（聊 AI 927 + 要成长 807）</p>
  <p>收入总和：44.49 元（聊 AI 15.25 + 要成长 29.24）</p>
</callout>
<callout emoji="📈">
  <p><strong>本周新增（对比上周）</strong></p>
  <p>新增视频：7</p>
  <p>新增粉丝：17</p>
  <p>新增收入：0.00 元</p>
</callout>
' --as user
```

### 推送到已有文档

如果数据采集工具已配置飞书推送（`config.json` 中 `feishu.enabled=true`），
每次 `./run.sh` 会自动把最新数据追加到飞书文档，无需手动操作。

### 飞书文档模板

参考 [`feishu-review-template.xml`](feishu-review-template.xml) 获取完整的 XML 模板。

---

> ✅ 完成这一步后，进入 [第三步：社群打卡填写](../step-3-community-checkin/README.md)
