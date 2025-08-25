# Makefile
.PHONY: collect process signals figs
PY=python3

collect:
	$(PY) nlp/collector.py --from-yesterday

process:
	$(PY) nlp/processor.py

signals:
	$(PY) nlp/signals.py

all: collect process signals
