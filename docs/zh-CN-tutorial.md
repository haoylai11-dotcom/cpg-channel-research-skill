# CPG Channel Research Skill 中文教程

这份教程面向第一次使用 Codex Skill 的用户。完成后，你可以用同一套研究流程运行咖啡、宠物食品、茶叶，或者创建自己的零食、美妆等 CPG 品类配置。

## 1. 这个 Skill 会做什么

它会按照品类配置连续运行多个研究渠道，并输出：

- 每个渠道发现的品牌和渠道伙伴；
- 官网、产品页、包装证据和来源链接；
- A/B/C 分级或渠道伙伴/排除状态；
- 包装机会，例如素袋贴纸转定制袋、新 SKU 低 MOQ、规格切换；
- 跨渠道去重结果；
- 每个渠道是否达到完成边界，以及为什么；
- 一份全渠道运行总结。

它不会因为找到 20 家就自动宣布完成。每个渠道都要达到 YAML 中规定的来源边界或饱和标准。

默认不会调用付费 Apollo/Apify、查找个人联系方式、创建 CRM 联系人或发送邮件。

## 2. 使用前准备

需要：

1. 已安装并登录 Codex CLI；
2. Git；
3. macOS、Linux，或 Windows 的 WSL/Git Bash；
4. 一个用于保存研究结果的工作目录。

检查命令是否可用：

```bash
codex --version
git --version
```

如果 `codex` 命令不存在，请先完成 Codex CLI 的安装与登录，再继续。

## 3. 下载和安装 Skill

```bash
git clone https://github.com/haoylai11-dotcom/cpg-channel-research-skill.git
cd cpg-channel-research-skill

mkdir -p ~/.codex/skills
cp -R cpg-channel-research ~/.codex/skills/
cp -R cpg-category-planner ~/.codex/skills/
```

重新打开 Codex，使它重新读取 Skill 目录。

确认安装目录存在：

```bash
ls ~/.codex/skills/cpg-channel-research
ls ~/.codex/skills/cpg-category-planner
```

以后更新：

```bash
cd cpg-channel-research-skill
git pull
rm -rf ~/.codex/skills/cpg-channel-research
cp -R cpg-channel-research ~/.codex/skills/
rm -rf ~/.codex/skills/cpg-category-planner
cp -R cpg-category-planner ~/.codex/skills/
```

`rm -rf` 这一行只删除已经安装的该 Skill 文件夹，不要修改成更宽泛的路径。

## 4. 建立研究工作目录

研究结果不应写进 Skill 仓库。单独建立一个目录：

```bash
mkdir -p ~/cpg-research-workspace
```

你也可以用现有项目目录，只要 Codex 对它有写权限。

## 5. 一键运行内置品类

在仓库根目录运行以下命令。

### Pet Food

```bash
./run-category.sh \
  --config cpg-channel-research/categories/pet-food.yaml \
  ~/cpg-research-workspace
```

### Coffee

```bash
./run-category.sh \
  --config cpg-channel-research/categories/coffee.yaml \
  ~/cpg-research-workspace
```

### Tea

```bash
./run-category.sh \
  --config cpg-channel-research/categories/tea.yaml \
  ~/cpg-research-workspace
```

命令启动后，Codex 会：

1. 读取品类 YAML；
2. 建立本轮运行清单；
3. 按 `run_order` 连续执行全部启用渠道；
4. 在渠道之间自动继续，不要求逐个确认；
5. 输出渠道文件、跨渠道去重和总结。

如果遇到登录、CAPTCHA、访问权限、法律风险判断或付费工具需求，它会保存已完成结果并说明阻塞原因。

## 5A. 新品类必须先做渠道规划

咖啡、Pet Food 和 Tea 已经有审核通过的内置配置。其他新品类先运行规划器，不要直接正式抓名单。

例如规划 Functional Beverages：

```bash
./plan-category.sh \
  --category "functional beverages" \
  --geography "United States" \
  ~/cpg-research-workspace
```

规划器只做小样本渠道侦察，输出：

```text
category-plans/functional-beverages/
├── channel-plan.md
├── category.draft.yaml
└── source-reconnaissance.csv
```

先检查渠道是否合理、来源是否可访问、包装定义是否正确、完成边界是否明确、是否有付费或登录风险。

Planner 还必须单独回答“这个品类有没有通用框架之外的特殊渠道”，包括监管/注册数据库、品类认证、专业人士推荐网络、垂直分销商和采购联盟、专业奖项/评分平台、订阅盒、协会会员目录、检测/配方实验室和其他品类原生生态。发现的特殊渠道会使用 `S01` 等自定义 ID，并单独写边界与完成条件；如果没有，也必须列出检查过的方向和查询，不能留空。

确认后编辑 YAML：

```yaml
approval:
  status: approved
  approved_by: "你的姓名或团队"
  approved_at: "YYYY-MM-DD"
```

然后才正式运行：

```bash
./run-category.sh \
  --config ~/cpg-research-workspace/category-plans/functional-beverages/category.draft.yaml \
  ~/cpg-research-workspace
```

未批准的 `draft` 配置会被运行器拒绝，因此不会出现“计划还没看就开始全量调研”的情况。

## 6. 在 Codex 对话里使用

也可以不用命令行运行器，直接在 Codex 中说：

```text
使用 $cpg-channel-research 和 pet-food.yaml，
完整运行 Pet Food 全部渠道，保存为本地文件，
不要调用付费工具、不要查联系人、不要写 CRM。
```

运行单一渠道：

```text
使用 $cpg-channel-research 和 pet-food.yaml，
只运行 08 包装设计师渠道，直到达到配置中的完成条件。
```

## 7. 如何理解 Pet Food 配置

文件位置：

```text
cpg-channel-research/categories/pet-food.yaml
```

主要字段：

```yaml
category: pet-food

target_products:
  - dry pet food
  - freeze-dried or air-dried pet food
  - pet treats and chews

non_targets:
  - veterinary clinic with no own packaged line
  - grooming, training, boarding, or walking service

qualifying_packaging:
  - non-spouted flexible pouch
  - flat-bottom bag
  - folding carton

packaging_opportunities:
  - plain bag plus label to custom printed bag
  - large pack to trial or sample size
  - subscription or bundle mailer box
```

`channels` 定义每条渠道的角色、搜索边界和完成条件。例如：

- 03：市场/批发平台品牌；
- 04：宠物食品代工和贴牌厂；
- 05：共享生产空间和孵化器；
- 06：原料及行业生态伙伴；
- 07：品牌目录和零售商在售品牌；
- 08：有宠物食品案例的包装设计师；
- 09：宠物行业展会参展商；
- 10：地域、获奖、新品、扩张等信号；
- 11：行业媒体、零售商、展会和竞品的社交关系种子。

## 8. 创建自己的品类

以零食为例：

```bash
cp cpg-channel-research/categories/category-template.yaml \
   cpg-channel-research/categories/snacks.yaml
```

至少填写以下内容：

```yaml
schema_version: 1
approval:
  status: draft
  approved_by: ""
  approved_at: ""
category: snacks
display_name: Snacks

target_products:
  - chips
  - popcorn
  - dried fruit

non_targets:
  - restaurant with no packaged retail line
  - ingredient supplier without a consumer brand

qualifying_packaging:
  - non-spouted flexible pouch
  - flat-bottom bag
  - folding carton

packaging_opportunities:
  - plain bag plus label to printed pouch
  - new flavor with low MOQ
  - variety pack or subscription box

run_order: ["07", "09", "10", "11", "03", "04", "05", "06", "08"]
channels:
  "07":
    name: snack_brand_directories
    role: brand_discovery
    boundary: "写明准备覆盖的目录、地区和分页范围"
    completion: "写明耗尽条件或连续低产出批次标准"
```

每条渠道必须有明确边界。不要只写“搜索所有品牌”，也不要把“找到 20 家”当成完成条件。

人工检查后，将 `approval.status` 改为 `approved`，并填写审批人和日期；否则正式运行器会拒绝执行。

然后运行：

```bash
./run-category.sh \
  --config cpg-channel-research/categories/snacks.yaml \
  ~/cpg-research-workspace
```

## 9. 运行结果在哪里

默认输出结构：

```text
research-output/<category>/<YYYY-MM-DD>/
├── run-manifest.md
├── channels/
│   ├── 03-....csv
│   ├── 04-....csv
│   └── ...
├── cross-channel-dedupe.csv
└── run-summary.md
```

重点检查：

- 每条记录是否有来源链接；
- `unknown` 是否被如实保留；
- 品牌和渠道伙伴是否分开；
- 包装机会是否有证据，而不是推测；
- `run-summary.md` 是否解释每个渠道为何完成或未完成；
- 待人工确认项是否写出了具体问题。

## 10. 配置 Lark/飞书

先复制环境变量模板：

```bash
cp .env.example .env
```

填写：

```dotenv
FEISHU_BASE_URL=https://open.larksuite.com
FEISHU_APP_ID=你的应用ID
FEISHU_APP_SECRET=你的应用密钥
FEISHU_BASE_TOKEN=你的多维表格BaseToken
FEISHU_CATEGORY_OVERVIEW_TABLE_ID=品类总览表ID
FEISHU_TOTAL_CRM_TABLE_ID=总CRM表ID
FEISHU_CHANNEL_TABLE_IDS_JSON={"03":"tbl...","04":"tbl..."}
```

`.env` 含密钥，不能提交到 GitHub。

只有在以下条件都满足时才使用：

```bash
./run-category.sh \
  --config cpg-channel-research/categories/pet-food.yaml \
  --write-lark \
  ~/cpg-research-workspace
```

条件包括：

- Lark 应用具有目标 Base 和表格的读写权限；
- Table ID 映射完整；
- 目标字段与研究输出存在明确映射；
- 写入前 dry-run 通过；
- 用户明确选择了 `--write-lark`。

重要限制：当前公开版本提供 Skill 工作流和批量写入规则，但没有一个可以适配任意飞书表结构的“零配置通用导入器”。如果目标表字段不同，必须先完成字段映射；不要假设 `--write-lark` 能自动理解所有自定义表格。

## 11. 分级和审核规则

- A：确认销售实体消费品，主力包装符合当前品类 YAML 的 `qualifying_packaging`。
- B：其他已确认的实体消费品牌，包括包装不匹配、看不清、预售、白牌或规模未知。
- C：只用于非消费品、证据充分的停业公司或真正的巨头。
- 渠道伙伴：代工厂、共享空间、原料/进口伙伴、包装设计师、3PL 等，不分 A/B/C，不直接进入品牌 CRM。
- 待人工确认：身份、业务类型、法律风险或产品证据无法安全判断时，写出具体问题。

人工审核通过的 A/B 品牌才可以进入联系人补充阶段。研究全渠道不等于授权查联系人或发邮件。

## 12. 常见问题

### `codex: command not found`

Codex CLI 未安装或不在 `PATH`。先确认：

```bash
which codex
codex --version
```

### `Category config not found`

配置路径不正确。建议从仓库根目录运行，并使用完整相对路径：

```bash
./run-category.sh --config cpg-channel-research/categories/pet-food.yaml ./workspace
```

### `Permission denied`

恢复脚本执行权限：

```bash
chmod +x run-category.sh cpg-channel-research/scripts/run_category.sh
```

### 为什么没有自动写飞书？

默认是本地安全模式。必须明确添加 `--write-lark`，并配置 `.env`、权限和表格字段映射。

### 为什么运行中暂停了？

通常是付费工具、登录/CAPTCHA、权限、法律风险判断或目的表缺失。这些属于必须由用户授权或处理的边界；已完成的渠道结果应当保留。

### 为什么没有 Apollo 联系人？

全渠道研究只负责公司和渠道伙伴。个人联系方式和 Apollo credits 需要单独授权，并且只允许用于人工审核通过的 A/B 品牌。

## 13. 推荐的实际流程

第一次使用时建议：

1. 先用本地模式跑一个品类；
2. 人工查看渠道文件、分级和包装机会；
3. 调整 YAML 中的目标、来源边界和完成条件；
4. 重新运行并确认结果稳定；
5. 最后再配置 Lark 字段映射和 `--write-lark`；
6. 联系人补充和外联继续作为独立、人工授权的阶段。

