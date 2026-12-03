# Pruning availability

Treat pruning as available only when runtime context, loaded instructions, or the user establishes the command and what it does. A harness name or an extension API does not establish that the agent or user can run a command. When support is unknown, consult a directly exposed, agent-callable command registry if one exists; never search files, probe the environment, or invent commands or plugins. If support stays unknown, recommend pruning conditionally with compaction as the fallback. A command that summarizes is compaction, not pruning.
