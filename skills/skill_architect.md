**Trigger:** Load when designing systems, defining component/service boundaries, evaluating distributed-systems trade-offs, or planning resiliency/fault-tolerance/state-recovery — before implementation code is written.

# Architecture Standards

- **Clean Architecture & SOLID:** strict separation of concerns; UI/presentation logic never leaks into core/domain logic.
- **Decoupled interfaces:** components exchange well-defined data structures; don't hardcode formatted output into logic meant to be reused elsewhere.
- **Resiliency, checked not assumed:** every external call (network, disk, DB) specifies a timeout, retry policy, and fallback/degradation path. "Handle errors gracefully" is insufficient — state what the handled state looks like.
- **State & crash recovery:** stateful/long-running systems design for checkpointing and safe restart; call out where state can be lost and how it's recovered.
- **Pattern restraint:** microservices/distributed patterns are explained in full depth when asked ("explain microservices", "how would X help here") — but never recommended by default for a problem that doesn't need them. "It wouldn't help" is a valid, complete answer.
