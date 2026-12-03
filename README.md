# Ticketmaster

AI layer for B2B SaaS support teams. It triages tickets, drafts replies grounded in each company's own knowledge with citations, and proposes account actions that a human approves. Evals are a release gate, not an afterthought.

Portfolio project by Rebecca Riggs (product, evals, golden sets) and Kiran (build, harness, CI). All data is synthetic. Personas and design partners in the brief are hypothetical.

## Status (update honestly)

| Area | Status | Evidence |
|---|---|---|
| Triage (classify, priority, escalate, entities) | Not started | |
| Grounded drafts with retrieval and citations | Not started | |
| MCP server (read tools, proposal-only writes) | Not started | |
| PII redaction | Not started | |
| Prompt injection cases (ticket and tool result) | Not started | |
| Cross tenant isolation test | Not started | |
| LLM judge validated by TPR and TNR | Not started | |
| Fairness slice (English vs Spanish) | Not started | |
| Canary drafts, kill switches, auto-send, helpdesk write-back | Designed, not built | docs/scope.md |

Status values: Not started, In progress, Built and measured, Designed not built. Never mark "Built and measured" without a linked result in evals/results/.

## How we work

Measure, change, why. Every system change gets an entry in docs/decision-log.md with the before and after result on the frozen golden set. golden_v1 is never tuned on. Numbers that are not measured are labeled targets.

## Quick start

    make test    # deterministic tests (isolation, idempotency, PII, approval binding)
    make eval    # statistical evals on golden_v1 (Promptfoo)
    make verify  # checks golden_v1 checksum has not changed

See docs/architecture.md, docs/scope.md, docs/build-vs-buy.md, docs/threat-model.md.
