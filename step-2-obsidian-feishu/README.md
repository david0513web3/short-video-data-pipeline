# 第二步：数据沉淀与复盘

把抖音采集的数据同步到 Obsidian 个人笔记，同时生成飞书复盘文档。

> 这一步可选。如果你只需要社群打卡，可以直接跳到第三步。

## 二选一

| 方式 | 适合谁 | 说明 |
|:----:|--------|------|
| **Obsidian 记录** | 已经在用 Obsidian 记笔记的人 | 数据自动写入每日日记 |
| **飞书复盘文档** | 想给社群/朋友分享数据的人 | 生成一篇飞书文档，可以转发 |

## A. Obsidian 每日复盘

### 安装模板

1. 打开你的 Obsidian 库
2. 把 [`obsidian-template.md`](obsidian-template.md) 的内容复制到你的日记模板中
3. 每次跑完数据采集，把最新一行数据填到模板对应位置

### 模板长这样

```markdown
# 每日复盘 - 2026-07-03

## 📊 抖音数据
- 粉丝：1734
- 获赞：28500
- 作品数：164
- 本周新增：7
- 累计变现：44.49 元

## 🎯 今天最重要的事
<!-- 自己写 -->
```

## B. 飞书复盘文档

### 前置条件

```bash
# 安装 lark-cli（飞书命令行工具）
# 从 https://open.feishu.cn/document/tools/cli 下载

# 完成认证
lark-cli auth login --domain all --no-wait --json
# 用飞书 App 扫码
```

### 生成复盘文档

```bash
# 把下面的内容替换成你自己的数据
lark-cli docs +create --content '
<title>每周数据复盘</title>
<p>数据时点：2026-07-03</p>
<callout emoji="📊">
  <p><strong>累计总量</strong></p>
  <p>视频发布总数：164</p>
  <p>粉丝总量：1734</p>
  <p>收入总和：44.49 元</p>
</callout>
<callout emoji="📈">
  <p><strong>本周新增</strong></p>
  <p>新增视频：7</p>
  <p>新增粉丝：17</p>
  <p>新增收入：0.00 元</p>
</callout>
' --as user
```

> 这个命令执行完，飞书里就会出现一篇复盘文档，你可以分享给朋友，或者发到群里。

---

> ✅ 完成这一步后，进入 [第三步：社群打卡](../step-3-community-checkin/README.md)
