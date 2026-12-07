---
name: evidence-log
description: 维护证据日志（始终启用）：记录、校验、归档证据条目。
---

# evidence-log

## 规则

- 新判断 → 在 research/evidence/EVIDENCE_LOG.md 追加条目（templates/evidence_entry.md）。
- ID 递增 E-001…；Evidence 用 `path:Lstart-Lend@commit7`。
- 提交 report 前运行 `python scripts/verify_evidence.py`，它会检查文件存在、行号范围有效、必填字段齐全。
- 状态机：UNVERIFIED → PARTIAL → VERIFIED；被反例推翻 → REFUTED（保留，不删除）。
