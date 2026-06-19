# Sync Sources

**Managed by `/sync`. Edit this file to add or remove source agents.**

Each entry tells `/sync` where to look for open threads and memory to pull into the AI-OS knowledge layer. The skill reads this file at the start of every sync run.

Since the monorepo stood up, sources are no longer external repos. They are the agent subfolders that live under this root. `/sync` reads them directly off disk — there is no remote fetch.

## Format

```
agent: <subfolder-name>
files:
  - path: <path-within-the-subfolder>
    target: <what to do with it>  # food-for-thought | knowledge-capture | skip
    notes: <optional context>
```

`target: food-for-thought` — threads from this file are candidates for import into `food-for-thought.md` here.  
`target: knowledge-capture` — entries from this file are candidates for import into `knowledge-base/captures/`.  
`target: skip` — read and surface for review during sync but do not import automatically.

---

## Active Sources

```
agent: recruiter
files:
  - path: food-for-thought.md
    target: food-for-thought
    notes: Recruiter agent open threads. Import threads that have cross-domain signal or are no longer purely recruiting-specific.
```

```
agent: content-creator
files:
  - path: Memory.md
    target: knowledge-capture
    notes: Content Creator standing learnings, voice corrections, tracker insights, and content strategy memory. Import entries that have cross-domain signal or inform the broader knowledge base.
```

---

## Notes on what to import vs. leave in the agent

Import a thread here when:
- It is no longer domain-specific (a model routing insight, a workflow pattern, a build convention)
- It has outgrown its agent and is now a cross-agent concern
- The agent is being wound down or folded into another

Leave a thread in its agent subfolder when:
- It is specific to that domain's operations (recruiting tactics, content formats)
- It will be actioned inside that agent and the resolution lives there
- The "Gate to revisit" condition is tied to activity in that agent

When in doubt, leave it in the agent and note it here as "seen in sync" without importing.
