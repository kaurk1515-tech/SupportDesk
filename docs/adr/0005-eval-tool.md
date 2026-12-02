# ADR 0005: Eval tool

Status: Proposed by Claude (principal engineer), awaiting decision from Rebecca and Kiran

## Context
We need repeatable evals that run in CI, compare prompt versions, and support code checks plus LLM judges.

## Options considered
- A. Promptfoo (config file in the repo).
- B. Braintrust (hosted).
- C. Custom scripts only.

## Recommendation
A. Promptfoo config in the repo, with code assertions and custom Python checks for P1 recall, schema validity, PII and language. Judge prompts are versioned files. Results saved to evals/results/. Review failures in a sheet.

## Consequences and tradeoffs
- Offline, versioned with the code, cheap, easy to explain.
- No hosted dashboard. Comparing runs is done from saved results.
- Judge validation (true positive and true negative rate) needs our own small script.

## Revisit trigger
If we need a shared dataset UI or experiment tracking that saved results cannot provide.
