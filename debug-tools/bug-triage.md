# Bug triage

Give every bug one label, then fix in this order.

| Priority | Meaning | Examples |
| --- | --- | --- |
| P0 | Crash or cannot finish the game | Error screen, soft lock, cannot restart |
| P1 | Breaks the core mechanic | Controls do not respond, collisions fail |
| P2 | Hurts the experience | Confusing UI, unfair difficulty |
| P3 | Cosmetic | Typos, misaligned text, small visual glitches |

Rules:

1. Fix every P0 first. Nothing else matters if the game crashes.
2. Then P1, then P2.
3. Stop adding features. Cut anything that is not finished.
4. Re-test after each fix. Fixing one bug often creates another.
