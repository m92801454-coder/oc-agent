# oc-agent

Running an OpenCode agent inside GitHub Actions, using a free OpenAI-compatible
endpoint (no API key). Answers are written back into this repo.

## How it works

- `opencode.json` — provider config: `freeagg` → `https://free-agg.a77601588.workers.dev/v1`
- `.github/workflows/oc-task.yml` — manual workflow (`oc-task`)
- `answer.md` — the latest answer (also copied to `answers/<UTC time>.md`)

## Trigger it

From the Actions tab: **oc-task → Run workflow**, fill `task` (and optionally `model`).

Or from the API:

```bash
T=ghp_xxx
curl -s -X POST \
  -H "Authorization: Bearer $T" \
  -H "Accept: application/vnd.github+json" \
  "https://api.github.com/repos/OWNER/oc-agent/actions/workflows/oc-task.yml/dispatches" \
  -d '{"ref":"main","inputs":{"task":"اكتب لي دالة بايثون للترتيب","model":"freeagg/auto-coding"}}'
```

Then read the result:

```bash
curl -s -H "Authorization: Bearer $T" \
  https://api.github.com/repos/OWNER/oc-agent/contents/answer.md \
  -H "Accept: application/vnd.github.raw"
```

## Models

| id | what it is |
| --- | --- |
| `freeagg/auto-coding` | best coding model available (DeepSeek V4.1 Flash 1M, Qwen…) |
| `freeagg/auto-long` | prefers long-context (1M) models |
| `freeagg/auto` | general fallback across all providers |
| `freeagg/runcrate::deepseek-ai/DeepSeek-V4.1-Flash` | DeepSeek V4.1 Flash, 1M |
| `freeagg/runcrate::deepseek-ai/DeepSeek-V4-Pro` | DeepSeek V4 Pro, 1M |
| `freeagg/runcrate::zai-org/GLM-5.3-Flash` | GLM 5.3 Flash, 1M |
| `freeagg/runcrate::Qwen/Qwen3.8-Flash` | Qwen 3.8 Flash, 1M |

The endpoint needs no key: any string works as the API key.
