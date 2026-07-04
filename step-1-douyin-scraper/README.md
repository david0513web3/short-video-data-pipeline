# 第一步：抖音数据采集

用工具自动抓取抖音创作者后台的数据，每天自动帮你记下来。

## 它采集什么？

| 数据 | 例子 | 说明 |
|:----:|:----:|------|
| 粉丝数 | 1734 | 当前总粉丝 |
| 获赞数 | 28500 | 累计获赞 |
| 作品数 | 164 | 累计发布视频数 |
| 本周新增 | 7 | 本周新发了多少条 |
| 累计变现 | 44.49 元 | 赚了多少钱（抖币/收入） |

## 安装

### 1. 先安装工具

```bash
# 从你的项目目录进去
cd short-video-data-pipeline

# 克隆数据采集工具
git clone https://github.com/david0513web3/douyin-data-scraper.git
cd douyin-data-scraper

# 一键安装（自动建虚拟环境 + 装 Playwright + 下 Chromium）
./setup.sh
```

### 2. 配置

```bash
# 编辑配置，只需要改你的名字
vim config.json
```

`config.json` 长这样：

```json
{
  "client_name": "你的抖音号名字",
  "data_dir": "data",
  "feishu": {
    "enabled": false
  }
}
```

> 小提示：`feishu.enabled` 先保持 `false`，等第二步再开飞书。

### 3. 登录（只需一次）

```bash
# 弹出一个 Chrome 窗口，用抖音 App 扫码登录
./.venv/bin/python login.py
```

> 这一步是用你的抖音号登录创作者后台。登录一次后就不用再登录了。

## 手动采集测试

```bash
./run.sh
```

成功后能看到：
```
data/
├── 抖音数据复盘.md    ← 可以打开看看，数据已经抓下来了
└── history.jsonl
```

## 设置每天自动采集（推荐）

```bash
# 每天早上 9 点自动抓取
./install-cron.sh --config config.json --hour 9 --minute 0
```

设置好之后就不用管了，每天它会自己跑。

---

## 常见问题

**Q：我没有创作者后台权限怎么办？**
A：只要发过视频就有权限。用抖音 App → 我 → 右上角三条杠 → 创作者中心，就能进。

**Q：登录弹出的页面打不开？**
A：确保电脑网络正常，Chrome 能打开网页。如果扫码没反应，试试重新运行 `login.py`。

**Q：采集完怎么看数据？**
A：打开 `data/抖音数据复盘.md` 文件就能看到。

---

> ✅ 完成这一步后，进入 [第二步：数据沉淀与复盘](../step-2-obsidian-feishu/README.md)
