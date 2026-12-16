# Dylign CPG Research OS 写入飞书完整教程

这份教程只讲一件事：怎样把 CPG Research OS 已经完成的品牌研究结果，安全地批量写入 Lark 国际版飞书多维表格。

整个过程分为一次性配置和日常使用两部分。管理员只需要完成一次应用、权限、表格和 `.env` 配置。配置完成以后，普通用户只要对系统说“把结果写入飞书”，不需要每次重新填写密钥或手工导入 CSV。

公开 GitHub 仓库提供的是 Agent 工作流、配置格式、批量写入规则和安全边界，不包含 Dylign 的真实凭证或一个可以绕过权限直接写入任意 Base 的通用导入器。实际 API 写入要求运行 Codex 的环境能够读取本地 `.env` 并访问 Lark OpenAPI；如果当前环境不具备这些条件，系统必须输出可导入 CSV 并说明阻塞原因，不能声称已经写入成功。

## 写入的内容是什么

本阶段写入的是品牌和渠道伙伴研究结果，包括公司名称、官网、来源渠道、产品信息、包装形式、包装匹配、A/B/C 分级、包装机会、证据链接、人工审核状态等。

本阶段不会自动查询个人邮箱或电话，不会调用 Apollo 或 Apify，不会创建个人联系人，也不会发送邮件。全渠道汇总表在这一阶段是“合格公司候选汇总”。品牌经过人工审核以后，才可以在单独授权下补充联系人并进入真正的联系人 CRM。

## 最终的飞书结构

建议一个品类使用一个飞书多维表格 Base。Base 内包含一张品类总览表、每个研究渠道一张表，以及一张全渠道候选汇总表。

例如 Pet Food 可以采用下面的结构：

```text
Pet Food BD Research
├── 01 品类与渠道总览
├── 03 市场平台
├── 04 代工厂与配方伙伴
├── 05 共享生产与孵化器
├── 06 原料与分销生态
├── 07 品牌目录与零售商
├── 08 包装设计师
├── 09 宠物行业展会
├── 10 区域与增长信号
├── 11 社交网络扩展
└── 全渠道 CRM 候选汇总
```

每个渠道表只需要三个主要视图。

`01 新发现` 展示刚刚搜索到、尚未完成研究的公司。`02 搜索分级` 展示已经补充公司、产品和包装信息的记录，并通过“人工审核”字段决定是否进入下一阶段。`03 联系人` 只展示人工审核通过的 A/B 品牌；这个视图代表联系人补充的候选入口，不代表系统已经获得联系人。

不要为 Apify、人工审核和 Apollo 分别创建多张重复表。它们应该是同一行记录在不同阶段被逐步补充，再通过视图和筛选条件呈现。

## 第一步：创建 Lark 自建应用

打开 [Lark Developer Console](https://open.larksuite.com/app)，登录 Dylign 所在的 Lark 组织，然后创建一个 Custom App。应用名称可以写成 `Dylign BD Research`。

进入应用的 `Credentials & Basic Info` 页面，保存 `App ID` 和 `App Secret`。这两个值属于密钥，只能放在本地 `.env` 文件中，不能放进 GitHub、飞书表格、聊天记录或截图。

Lark 官方的自建应用说明见：[Create a custom app](https://open.larksuite.com/document/client-docs/h5/development-guide/step1)。

## 第二步：申请多维表格权限

在应用后台打开 `Permissions & Scopes`，申请能够查看和编辑 Base 的权限。Lark 英文界面通常显示为 `View, comment, edit and manage Base`；如果界面名称发生变化，以 Base/Bitable 记录读取、创建和更新接口所要求的权限为准。

权限添加完成后，为应用创建版本并提交发布。正式组织里的权限通常需要管理员审核；测试环境的授权方式可能不同。只有权限已经在正式版本中生效，真实 Base 才能正常写入。

Lark 官方权限说明见：[Apply for API permissions](https://open.larksuite.com/document/server-docs/getting-started/overview-of-app-scopes)。

## 第三步：创建或准备飞书多维表格

在 Lark 中创建一个新的 Base，或者打开准备接收研究结果的现有 Base。

如果使用现有表格，先确认里面没有同名但类型不同的字段。例如“官网”不能一张表是文本、另一张表是附件；“分级”不能一张表是单选、另一张表是数字。渠道表最好使用同一套字段结构，这样系统才能稳定批量写入和跨渠道汇总。

推荐的最小字段如下：

| 字段 | 建议类型 | 用途 |
|---|---|---|
| 公司 | 文本，主字段 | 品牌或公司名称 |
| 官网 | URL | 官方网站 |
| 官网域名 | 文本 | 跨渠道去重键 |
| 来源渠道 | 多选 | 从哪些渠道发现 |
| 来源页面 | URL 或文本 | 原始名单、目录或搜索证据 |
| 公司类型 | 单选 | 品牌／渠道伙伴／同行／其他 |
| 产品类型 | 文本 | 主力产品 |
| 包装形式 | 文本 | 已观察到的零售包装 |
| 包装匹配 | 单选 | 直接匹配／外包装机会／潜在切换／不匹配／unknown |
| 分级 | 单选 | A／B／C |
| 分级理由 | 文本 | 可追溯的判断理由 |
| 包装机会 | 多选或文本 | 低 MOQ、新 SKU、规格切换、订阅盒等 |
| 近期信号 | 文本 | 发布、获奖、扩产、进入零售等信号 |
| 证据链接 | 多行文本 | 每行一个证据 URL |
| 需要人工确认 | 复选框 | 是否存在关键不确定项 |
| 人工审核 | 单选 | 待审核／通过／不通过 |
| 备注 | 多行文本 | 排除原因、合作伙伴类型或风险提示 |

如果你已经有自己的字段名称，可以继续使用，但需要让系统知道字段映射。不要为了适配教程而删除现有人工字段。

## 第四步：把应用加入 Base

仅仅创建应用和申请 API 权限还不够。应用必须成为目标 Base 的协作者，否则即使密钥正确也会返回无权限错误。

打开 Base 的分享或协作者设置，把刚才创建的 `Dylign BD Research` 应用添加为协作者，并给予可编辑权限。如果 Base 开启了高级权限，还要确保包含该应用的角色或协作者组拥有目标表和字段的读写权限。

Lark 官方 Base API 说明明确要求：使用 `tenant_access_token` 访问 Base 时，应用必须是该 Base 的所有者或协作者。参见：[Base overview](https://open.larksuite.com/document/server-docs/docs/bitable-v1/bitable-overview)。

## 第五步：取得 Base Token 和 Table ID

打开目标 Base，浏览器地址通常类似：

```text
https://your-team.larksuite.com/base/BASE_TOKEN?table=TABLE_ID&view=VIEW_ID
```

`/base/` 后、问号前的部分是 Base Token，也就是配置中的 `FEISHU_BASE_TOKEN`。

`table=` 后面的值是当前数据表的 Table ID。切换到不同数据表后，复制对应的 `table=` 值。

你需要记录：

- 品类与渠道总览表的 Table ID；
- 全渠道候选汇总表的 Table ID；
- 每个渠道表对应的 Table ID。

不要把 `view=` 后面的 View ID 当作 Table ID。系统写入的是数据表，视图只是同一批记录的筛选展示。

## 第六步：填写 `.env`

在研究输出 workspace 中复制示例配置：

```bash
mkdir -p ./workspace
cp .env.example ./workspace/.env
```

打开 `./workspace/.env`，填写下面这些值：

```dotenv
FEISHU_BASE_URL=https://open.larksuite.com
FEISHU_APP_ID=
FEISHU_APP_SECRET=
FEISHU_BASE_TOKEN=xxxxxxxxxxxxxxxx

FEISHU_CATEGORY_OVERVIEW_TABLE_ID=tblxxxxxxxxxxxx
FEISHU_TOTAL_CRM_TABLE_ID=tblxxxxxxxxxxxx
FEISHU_CHANNEL_TABLE_IDS_JSON={"03":"tblxxxxxxxxxxxx","04":"tblxxxxxxxxxxxx","05":"tblxxxxxxxxxxxx","06":"tblxxxxxxxxxxxx","07":"tblxxxxxxxxxxxx","08":"tblxxxxxxxxxxxx","09":"tblxxxxxxxxxxxx","10":"tblxxxxxxxxxxxx","11":"tblxxxxxxxxxxxx"}

FEISHU_MONTHLY_CALL_BUDGET=10000
FEISHU_STOP_AT_CALLS=8000
FEISHU_BATCH_SIZE=500
```

这里必须使用 Lark 国际版地址 `https://open.larksuite.com`，不要改成中国版飞书 API 地址。

`FEISHU_CHANNEL_TABLE_IDS_JSON` 必须是合法 JSON。渠道编号和 Table ID 都需要双引号；最后一个项目后面不能有逗号。

`.env` 不能提交到 GitHub。仓库只保留没有真实密钥的 `.env.example`。

## 第七步：先执行 dry-run

正式写入前先检查配置和计划，不调用写入接口：

```bash
./run-category.sh \
  --config cpg-channel-research/categories/pet-food.yaml \
  --write-lark \
  --dry-run \
  ./workspace
```

这个命令会确认品类计划已经批准、特殊渠道扫描已经完成、workspace 存在，并显示即将交给研究 Agent 的任务。它不会写入飞书。

接着让系统完成本地研究、字段匹配和写入计划。真正写入前，它还必须在本地完成数据质量检查，包括官网域名去重、必填字段、证据链接、字段类型、人工字段保护、批次数量和预计 API 调用数。

如果 dry-run 显示表 ID 不对应、字段缺失、字段类型冲突、重复记录异常或 API 额度不足，不要正式写入。先修改配置或表结构，再重新 dry-run。

## 第八步：正式批量写入

最简单的使用方法是直接在自然语言对话中说：

> 把这次 Pet Food 的研究结果写入飞书。

系统会检查目标 Base、权限、字段映射、API 额度和 dry-run，然后集中批量写入。

也可以使用一键命令：

```bash
./run-category.sh \
  --config cpg-channel-research/categories/pet-food.yaml \
  --write-lark \
  ./workspace
```

`--write-lark` 只授权本轮品牌和渠道伙伴研究结果写入配置好的 Base。它不授权 Apollo、Apify、个人联系方式、联系人 CRM 或外联。

## 系统正式写入时会做什么

系统首先分页读取本次需要的表，并缓存到本地。后续去重、匹配、字段计算和 dry-run 都在本地完成，不会为了检查每家公司而反复调用飞书。

全部本地计算完成后，系统使用批量创建或批量更新接口写入，每批最多 500 条。不会逐行写入，也不会同时并发写同一张表。

写入完成后，只进行一次汇总回读，核对总记录数、创建数、更新数、跳过数和异常数。不会逐条读取刚刚写入的记录。

同一官网域名再次出现时，应更新或合并已有公司，而不是创建重复行。来自多个渠道的品牌会保留全部来源渠道和证据。

人工字段不会被覆盖，包括人工审核、人工修改的分级、联系人状态、下一步动作和已发送记录。

## API 额度规则

Dylign 的月度飞书 API 预算是 10,000 次。系统需要在本地维护调用计数；累计达到 8,000 次时，立即停止所有飞书 API 调用并通知用户。

暂停期间不得进行鉴权、字段读取、dry-run 查询或写入。研究可以继续在本地完成，待导入结果应保存为带日期的 CSV，之后再统一导入或恢复 API 写入。

如果历史调用量无法可靠获得，必须记录为 `unknown` 或用户确认的下限，不能猜测一个数字。

## 怎样确认写入成功

正常完成后，系统应报告：

```text
本次读取表数：10
本次创建：126
本次更新：34
本次跳过：18
本次异常：0
本次飞书 API 调用：12
本月累计调用：327
汇总回读：记录数量一致
```

实际数字会随表数、分页数量和写入批次变化。重点是创建、更新、跳过和异常数量能够与本地计划对应，并且最后一次汇总回读一致。

然后在飞书中随机抽查几条记录，确认官网、来源、包装形式、分级、证据链接和人工审核状态位于正确字段。不要只看总行数。

## 常见问题

### Permission denied

先检查应用是否已发布并取得 Base 权限，再检查应用是否已经被添加为目标 Base 的协作者。如果启用了高级权限，还要检查应用所在角色是否拥有目标表和字段的读写权限。

### WrongBaseToken

`FEISHU_BASE_TOKEN` 填错了，或者复制了 Wiki、文档、视图的 token。重新从独立 Base 地址的 `/base/BASE_TOKEN` 位置获取。

### WrongTableId

把 View ID 当成了 Table ID，或者 Table ID 属于另一个 Base。切换到目标数据表，重新复制 URL 中 `table=` 后的值。

### 字段不存在或字段类型不一致

不要让系统凭猜测写入。先核对飞书字段名称、字段类型和映射。尤其检查 URL、单选、多选、复选框和关联字段。

### 重复品牌越来越多

确认所有渠道都填写了“官网域名”，并使用标准化域名作为主去重键。没有官网的记录只能暂时按规范化公司名匹配，并标记人工确认。

### Write conflict 或 TooManyRequest

不要同时运行两个写入任务，也不要逐行写同一张表。等待当前任务结束后再重试未完成的批次。不要在结果不明时整批无条件重跑，以免产生重复数据。

### API 额度暂停

停止所有飞书请求，把结果保存在本地 CSV。不要通过反复鉴权或读取表结构来“测试是否恢复”。管理员确认额度可用后再重新执行 dry-run。

## 如果不想配置 API

系统仍然可以完成全部研究，并输出可导入 CSV。你可以对系统说：

> 不调用飞书 API，把这次结果生成成可导入 CSV。

系统会保留与飞书字段对应的列名。你可以在飞书中使用“导入 Excel/CSV”完成手工导入。手工导入前仍然需要检查重复域名、字段类型和人工字段保护。

## 最简单的日常操作

管理员完成一次性配置以后，普通用户只需要记住两句话：

> 把这次研究结果写入飞书。

如果暂时不允许 API 写入：

> 生成飞书可导入 CSV，不要调用飞书 API。

系统会负责检查配置、执行 dry-run、批量写入、汇总回读和报告调用量。只有权限、字段映射、额度或目标 Base 不明确时，才会停下来询问。
