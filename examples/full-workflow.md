# 完整流程演示

以一个新人小白的视角，走一遍完整流程。

## 背景

小明刚加入打卡社群，他的任务是：
- ✅ 每周拍视频发抖音
- ✅ 把抖音数据填到社群飞书表格里
- ✅ 每周写点复盘

他只有一个抖音号，叫「小明爱生活」。

## 开始！

### 📦 下载工具

```bash
git clone https://github.com/david0513web3/short-video-data-pipeline.git
cd short-video-data-pipeline

# 进入采集工具
git clone https://github.com/david0513web3/douyin-data-scraper.git
cd douyin-data-scraper
./setup.sh
```

### 📝 配置

```bash
vim config.json
```

改成：

```json
{
  "client_name": "小明爱生活",
  "data_dir": "data",
  "feishu": { "enabled": false }
}
```

### 📱 登录

```bash
./.venv/bin/python login.py
```

弹出一个 Chrome 窗口，用抖音 App 扫码登录创作者后台。

### ⚡ 测试采集

```bash
./run.sh
```

看到 `data/抖音数据复盘.md` 文件中有数据出来，就说明成功了。

### ⏰ 设置每天自动跑

```bash
./install-cron.sh --config config.json --hour 9 --minute 0
```

这样每天早上 9 点自动采集，小明什么都不用做了。

---

### 📋 每周打卡

周五/周日的时候，小明来做打卡：

```bash
# 1. 在群里复制打卡文档链接
# 2. 搜自己的名字
lark-cli sheets +cells-search \
  --url "https://xxx.feishu.cn/docx/xxx" \
  --find "小明爱生活"
# → 找到行号是 138

# 3. 读表头
lark-cli sheets +csv-get --url "..." --range "A1:K2"

# 4. 用采集到的数据填进去
# 假设数据是：视频7条，粉丝1734，收入44.49
lark-cli sheets +cells-set \
  --url "..." \
  --range "F138:H138" \
  --cells '[[{"value":7},{"value":1734},{"value":44.49}]]' \
  --as user

# 5. 完成！整个过程不到 2 分钟
```

### 每天的生活

- **自动采集：** 每天 9 点，电脑自己跑采集脚本，数据记到本地
- **每周打卡：** 周五/周日，跑几个命令 2 分钟搞定打卡
- **总结复盘：** 有空打开复盘文档看看自己的进步
