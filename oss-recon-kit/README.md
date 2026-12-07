# OSS Recon Kit — 大型开源项目 1 天/4 天理解与 Sensing Report 工具包

适配 Trae（Skills / Rules / 自定义智能体 / MCP）与 Cline（.clinerules / subagents）。

## 目录

- `.trae/rules/project_rules.md` 全局规则（证据纪律）
- `.trae/skills/*/SKILL.md` 7 个 Skill
- `.trae/agents/*.md` Subagent 角色提示词（Trae 自定义智能体可粘贴；Cline 可作 subagent 任务）
- `.clinerules/recon.md` Cline 版规则
- `workflows/` Day1 / Day2-3 / Day4+ 三个工作流（可直接粘贴为 prompt）
- `scripts/` 自动化脚本（hotspot、依赖图、入口扫描、证据校验）
- `templates/` evidence log、trace card、假设、report 模板
- `mcp/mcp.json.example` Codebase Memory MCP 配置示例
- `research/` 研究产物目录骨架

## 安装

1. 把整个包内容复制到「被研究仓库」的根目录（或其同级研究工作区）。
2. `bash scripts/setup.sh` 初始化 research/ 并检查工具。
3. Trae：在设置中确认 Skills/Rules 目录被识别（不同版本路径可能不同；若未识别，
   把 SKILL.md 内容粘贴到 自定义智能体 / 规则 中即可）。
4. 对话中输入：`执行 workflow day1`（见 workflows/day1.md）。

## 使用顺序

Day1 → `skills/repo-recon` → `hotspot-scan` → `trace-card`
Day2-3 → `dep-graph` → `code-graph-query`（需 MCP）
Day4+ → `hypothesis-bench` → `sensing-report`
全程：`evidence-log`（规则强制）

## 注意

- MCP 包名/安装方式请以 Codebase Memory MCP 项目官方 README 为准，mcp.json 仅为占位示例。
- 所有结论必须写入 research/evidence/，无证据一律标记 UNVERIFIED。
