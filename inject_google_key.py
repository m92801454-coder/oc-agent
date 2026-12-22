import json, os

key = os.environ.get("GOOGLE_API_KEY", "")
if not key:
    raise SystemExit(0)
p = "opencode.json"
cfg = json.load(open(p))
for g in cfg.get("providers", {}).values():
    if g.get("name") == "google":
        g.setdefault("settings", {})["apiKey"] = key
json.dump(cfg, open(p, "w"), indent=2)
print("google provider apiKey injected")
