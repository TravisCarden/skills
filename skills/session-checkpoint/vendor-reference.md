# Vendor reference

Last checked: 2026-11-30. These are the maintainer's recommendation labels and documented cache behavior, not a live catalog or proof of availability, pricing, or identical capabilities. This file can change independently of the skill's decision rules.

## Default model mapping

Use this table only when no user or runtime tier mapping is supplied. Blank cells have no mapped model.

| Vendor | Strongest | Strong | Standard | Light |
|---|---|---|---|---|
| Anthropic | Claude Fable | Claude Opus | Claude Sonnet | Claude Haiku |
| OpenAI | GPT Astra | GPT Sol | GPT Terra | GPT Luna |
| Google | Gemini Carbon | Gemini Neon | Gemini Hydrogen | Gemini Flash-Lite |
| DeepSeek | | DeepSeek V4 Pro | DeepSeek V4 Flash | |
| Tencent | | Hy4 | Hy4 flash | |
| Z.ai | | GLM-5.3 | GLM-5.3-Flash | |

Users can replace this table by assigning tiers to exact model names and vendors in their existing agent instructions or checkpoint request. A supplied mapping replaces this table completely; omitted tiers have no mapped model. No installed skill file needs to change.

## Prompt cache behavior

Cache behavior belongs to the serving provider, not the model vendor: an open-weight model served by another host follows that host's rules. "Not documented" means the first-party docs say nothing; treat the action as possibly discarding the cache. Every provider below caches by prompt prefix, so any change discards the cache from the first changed token onward, and an entry that has expired from idle time is already gone.

| Provider | Model switch | Thinking or effort change | Pruning or compaction | Idle expiry | Cached read price |
|---|---|---|---|---|---|
| [Anthropic](https://platform.claude.com/docs/en/build-with-claude/prompt-caching#what-invalidates-the-cache) | Not documented | [Discards the whole cache](https://platform.claude.com/docs/en/build-with-claude/thinking#thinking-and-prompt-caching) | [Discards from the change onward](https://platform.claude.com/docs/en/build-with-claude/context-editing) | 5 min, or 1 h opt-in | 0.025–0.1× input |
| [OpenAI](https://developers.openai.com/api/docs/guides/prompt-caching#which-settings-affect-the-cached-prefix) | Discards | Discards unless sent as a configuration update | Discards from the change onward | 30 min minimum, or 12 h | 0.05–0.1× input |
| [Google](https://aistudio.google.com/docs/caching#what-breaks-your-cache) | Discards | Discards the whole cache | Discards from the change onward | Up to 24 h, best effort | 0.05–0.1× input |
| [DeepSeek](https://api-docs.deepseek.com/guides/kv_cache) | Not documented | Not documented | Discards from the change onward | Hours to days, best effort | About 0.02–0.03× input |
| [Tencent](https://www.tencentcloud.com/document/product/1300/85047) | Not documented | Not documented | Discards from the change onward | Not stated | About 0.05× input |
| [Z.ai](https://docs.z.ai/guides/capabilities/cache) | Not documented | Not documented | Not documented | Not stated | About 0.2× input ([pricing](https://docs.z.ai/guides/overview/pricing)) |
| [OpenRouter](https://openrouter.ai/docs/guides/best-practices/prompt-caching.md) | Routes caches per model | Follows the provider | Follows the provider | Sticky routing ends after 60 min idle | Follows the provider |

## Selection rule

A vendor is included when its models hold at least 5% of programming token usage on [OpenRouter's public rankings](https://openrouter.ai/rankings) over the last 30 days, or when it is the first-party vendor of a widely used coding agent. On 2026-11-30, OpenRouter's programming-language data (2026-10-31 to 2026-11-29) admitted DeepSeek (31.5%), Tencent (14.0%), and Z.ai (7.0%); Claude Code, Codex, and Gemini CLI admitted Anthropic, OpenAI, and Google. Shares are lower bounds summed from the published top models. Recheck the rule and every table when updating this file.
