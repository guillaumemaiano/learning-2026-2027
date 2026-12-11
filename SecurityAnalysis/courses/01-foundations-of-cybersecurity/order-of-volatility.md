# Order of Volatility

The Order of Volatility (OoV) is a principle in digital forensics that determines the order in which evidence should be collected during an investigation.

The rule is simple: collect the most volatile evidence first, because it is the most likely to disappear or change.

## Practical example

Suppose an organisation suspects a server has been compromised.

If investigators immediately shut it down, they may lose:
- Malware running only in memory.
- Active network connections.
- Encryption keys held in RAM.
- Evidence of currently running processes.
Instead, they should first preserve relevant live system information, then acquire persistent storage and other evidence.
Why it matters
The Order of Volatility helps investigators:
- Preserve evidence before it disappears.
- Avoid destroying potentially valuable forensic information.
- Establish a defensible evidence-collection procedure.
- Maintain evidence integrity and chain of custody.

> Key takeaway: In digital forensics, the order in which you collect evidence can determine whether that evidence remains available at all.

## Balancing

Evidence preservation and incident containment are two competing priorities that must be balanced.

The Order of Volatility is a forensic acquisition principle. It does not mean investigators should allow an attack to continue while they collect evidence.

> Containment takes precedence when delay would cause unacceptable harm. Evidence preservation should be integrated into containment whenever possible.

This is why incident response requires judgement rather than blindly following a forensic checklist.