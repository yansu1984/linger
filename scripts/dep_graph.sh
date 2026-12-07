#!/usr/bin/env bash
mkdir -p research/05_graphs
if [ -f package.json ]; then
  npx --yes dependency-cruiser --init auto >/dev/null 2>&1 || true
  npx --yes dependency-cruiser -T json src apps packages -o research/05_graphs/deps.json 2>/dev/null
  npx --yes dependency-cruiser -T dot src apps packages 2>/dev/null > research/05_graphs/deps.dot
fi
if ls *.py */*.py >/dev/null 2>&1; then
  pip install -q pydeps 2>/dev/null
  for d in $(find . -maxdepth 2 -name __init__.py -not -path './.venv/*' -exec dirname {} \; | head -5); do
    pydeps "$d" --noshow -T svg -o "research/05_graphs/py_$(basename $d).svg" 2>/dev/null
  done
fi
if [ -f go.mod ]; then go mod graph > research/05_graphs/go_mod_graph.txt; go list -deps ./... > research/05_graphs/go_deps.txt 2>/dev/null; fi
ls research/05_graphs
