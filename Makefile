.PHONY: check

# Offline, no hardware, no deps beyond python3/bash.
check:
	python3 -c "import sys; [compile(open(f).read(), f, \"exec\") for f in sys.argv[1:]]" tools/*.py
	for f in tools/*.sh; do bash -n "$$f" || exit 1; done
	python3 -c "import json, sys; [json.load(open(f)) for f in sys.argv[1:]]" tools/*.json
	for f in CLAUDE.md GEMINI.md; do [ "$$(readlink $$f)" = AGENTS.md ] || { echo "$$f must symlink to AGENTS.md"; exit 1; }; done
