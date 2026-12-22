#!/bin/bash
U=${1:?url required}
N=${2:-6000}
python3 - "$U" "$N" <<'PY'
import html, re, sys, urllib.request
u, n = sys.argv[1], int(sys.argv[2])
if not u.startswith("http"):
    print("only http/https URLs"); sys.exit(0)
try:
    raw = urllib.request.urlopen(urllib.request.Request(u, headers={"User-Agent": "Mozilla/5.0"}), timeout=20).read().decode("utf-8", "replace")
except Exception as e:
    print("fetch error:", e); sys.exit(0)
raw = re.sub(r"(?is)<(script|style|noscript|svg).*?</\1>", " ", raw)
raw = re.sub(r"(?is)<br\s*/?>|</(p|div|li|h[1-6]|tr)>", "\n", raw)
txt = html.unescape(re.sub(r"<[^>]+>", "", raw))
txt = re.sub(r"[ \t]+", " ", txt)
txt = re.sub(r"\n\s*\n+", "\n", txt).strip()
print(txt[:n])
PY
