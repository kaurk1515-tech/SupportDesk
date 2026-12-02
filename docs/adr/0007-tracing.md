# ADR 0007: Tracing and observability

Status: Proposed by Claude (principal engineer), awaiting decision from Rebecca and Kiran

## Context
We need traces with tokens, cost, latency and versions for every run, including each step of the agent loop.

## Options considered
- A. Langfuse SDK called from our own wrapper and orchestrator.
- B. OpenRouter Broadcast to Langfuse only.

## Recommendation
A. Our wrapper emits one trace per ticket with a span per step (guardrail, triage, retrieval, draft, each tool call), tagged with org id, prompt hash, model and tool schema version. Trace retention capped at 30 days. PII redaction runs before anything is sent.

## Consequences and tradeoffs
- Step level visibility that gateway level tracing alone cannot give.
- Small instrumentation overhead, to be measured.
- Synthetic data only, so retention and privacy risk is low in the prototype.

## Revisit trigger
If instrumentation overhead affects the latency targets.
