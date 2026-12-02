# Threat model

| Threat | Control | Test | Owner |
|---|---|---|---|
| Prompt injection via ticket | Untrusted data handling, screening | tests/safety | |
| Prompt injection via tool result | Same, plus scoped tools | tests/safety | |
| Cross tenant leak | RLS, tenant filter on retrieval and tools | tests/isolation | |
| PII in model calls or traces | Redaction before model call, regex audit | tests/safety | |
| Duplicate or unapproved write | Approval bound to action ID, idempotency key | tests/safety | |
