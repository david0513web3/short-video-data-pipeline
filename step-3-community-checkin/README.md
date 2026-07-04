# 第三步：社群打卡填写

将汇总数据填入第三方社群指定的飞书打卡表格（如聂风打卡社群的「成员飞书记录表」）。

## 什么是社群打卡？

许多社群（如姜胡说·聂风打卡社群）会要求成员每周把数据填入一个共享的飞书表格：

| 组别 | 成员 | 视频数量 | 粉丝总数 | 变现金额 |
|:----:|:----:|:--------:|:--------:|:--------:|
| 5组 | 清水湖 | 7 | 1734 | 44.49 |

社群不同，表格结构和填写要求也不同。本步提供通用的操作流程。

## 一步操作脚本

参考 [`feishu-sheet-write.sh`](feishu-sheet-write.sh) 脚本，配置好参数后一键写入：

```bash
# 配置环境变量
export LARK_DOC_URL="https://xxx.feishu.cn/docx/文档ID"
export LARK_SHEET_TOKEN="电子表格token"
export LARK_SHEET_ID="工作表ID"
export MEMBER_NAME="清水湖"
export VIDEO_COUNT=7
export FANS_COUNT=1734
export INCOME=44.49

# 执行写入
bash feishu-sheet-write.sh
```

## 通用操作流程

### 1. 找到打卡文档中的嵌入表格

社群打卡文档通常是一篇飞书文档，里面嵌了一张电子表格。

```bash
# 打开文档查看结构
lark-cli docs +fetch --doc "文档URL" --scope outline

# 找到「成员飞书记录表」章节的 block-id，获取嵌入的表格信息
lark-cli docs +fetch --doc "文档URL" \
  --scope section --start-block-id "章节block-id" --detail full
```

返回中会出现：
```xml
<sheet token="表格token" sheet-id="工作表ID"></sheet>
```

### 2. 查找自己在表格中的位置

```bash
# 搜索成员名称
lark-cli sheets +cells-search \
  --spreadsheet-token "表格token" \
  --sheet-id "工作表ID" \
  --find "你的微信名"
```

记录你的行号。

### 3. 确定要填写的列

读取表头确认本周数据要填在哪三列：

```bash
# 读表头（row 1-2）确认列对应关系
lark-cli sheets +csv-get \
  --spreadsheet-token "表格token" \
  --sheet-id "工作表ID" \
  --range "A1:Q2"
```

典型的7月第一周列映射：

| 列 | 字段 | 说明 |
|:--:|------|------|
| F | 视频数量 | 本周新增视频数 |
| G | 粉丝总数 | 当前累计粉丝数 |
| H | 收入总和 | 自媒体系+AI变现金额 |

### 4. 写入数据

```bash
lark-cli sheets +cells-set \
  --spreadsheet-token "表格token" \
  --sheet-id "工作表ID" \
  --range "F138:H138" \
  --cells '[[{"value":7},{"value":1734},{"value":44.49}]]' \
  --as user
```

### 5. 验证

```bash
lark-cli sheets +csv-get \
  --spreadsheet-token "表格token" \
  --sheet-id "工作表ID" \
  --range "F138:H138"
```

## 不同社群的打卡配置

每个社群可能有不同的表格结构和字段名称。参考 [`checkin-mapping-example.sh`](checkin-mapping-example.sh) 配置映射关系。

### 常见社群打卡需求

| 社群 | 表格字段 | 注意 |
|------|---------|------|
| 聂风打卡社群 | 视频数量 / 粉丝总数 / 变现金额 | 每周三列（F/G/H），7月第一周 |
| 其他社群 | 视情况而定 | 先读表头确定列映射 |

## 权限问题

如果提示 `40403 no permission`：

```bash
# 方法1: 在飞书页面点击「申请编辑权限」
# 方法2: 使用命令行申请
lark-cli drive +apply-permission \
  --token "文档token" \
  --type sheet \
  --perm edit \
  --remark "请给编辑权限，谢谢" \
  --as user

# 方法3: 联系社群管理员加权限
```

## 定时打卡（进阶）

配合 macOS launchd 或 crontab，可以实现每周自动打卡：

```bash
# 每周日 20:00 执行打卡
0 20 * * 0 cd /path/to/project && bash feishu-sheet-write.sh
```
