.PHONY: test eval verify
test:
	@echo "TODO: run deterministic tests in tests/"
eval:
	npx promptfoo eval -c evals/promptfooconfig.yaml
verify:
	./scripts/verify_golden.sh
