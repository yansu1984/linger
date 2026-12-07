# Workflow Day4+：假设验证与 benchmark（针对 Linger；其他项目替换主题）

主题清单（每个先写假设，再查证）：

- H-PolyStrata：核心价值是否来自按 expert 热度的 GPU/RAM/SSD 分层放置？放置输入、更新频率、失效条件（冷启动、长上下文、并发、工具调用）？benchmark 测的是写作吞吐还是 agent 负载？
- H-Memory：记忆/wiki 的事实抽取、去重、冲突、时效、权限、撤销如何实现？错误事实如何被污染/纠正？
- H-Exec：desktop/browser 执行的权限模型、审批分级、审计、回滚、沙箱边界？
- H-Teams：多 agent 共享状态（如 team.md）的一致性、覆盖冲突、失败恢复、成本调度？
- H-Proactive：主动 agent 规则重写的反馈信号、收敛性、误学习与可回滚性？
- H-Sched：本地模型的前台/后台优先级与降级策略？

```
对每个假设：skill hypothesis-bench → benchmarker 实验（或 NOT_RUN）→ skeptic 反例 →
更新 EVIDENCE_LOG → 汇总 07_hypotheses.md。
最后：skill sensing-report 生成 08_sensing_report.md。
```

竞品对比：本地推理（llama.cpp/vLLM）、agent 框架、云端 personal agent，写入 research/09_competitive.md。
