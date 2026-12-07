#!/usr/bin/env bash
set -e
mkdir -p research/{evidence,03_hotspots,04_traces,05_graphs,07_bench}
[ -f research/evidence/EVIDENCE_LOG.md ] || cp -n research/evidence/EVIDENCE_LOG.md research/evidence/ 2>/dev/null || echo "# EVIDENCE LOG" > research/evidence/EVIDENCE_LOG.md
echo "commit: $(git rev-parse HEAD 2>/dev/null)" > research/00_meta.md
for t in git rg python3 node; do command -v $t >/dev/null && echo "ok $t" || echo "MISSING $t"; done
