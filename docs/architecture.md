# Architecture

Add one diagram here (ticket in, guardrail layer, orchestrator, classifier, retriever and grounded reply, agent loop with MCP tools, approval queue, audit log, traces).

Single orchestrator over one Postgres database with row level security on every table. Offline eval harness gates every change.
