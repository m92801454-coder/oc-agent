#!/bin/bash
Q=${1:?query required}
N=${2:-6}
python3 - "$Q" "$N" <<'PY'
import base64, html, re, sys, urllib.parse, urllib.request
q, n = sys.argv[1], int(sys.argv[2])
UA = "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 Chrome/120 Safari/537.36"
def clean(s):
    return re.sub(r"\s+", " ", html.unescape(re.sub(r"<[^>]+>", "", s))).strip()
def get(u):
    return urllib.request.urlopen(urllib.request.Request(u, headers={"User-Agent": UA}), timeout=20).read().decode("utf-8", "replace")
def blink(u):
    if "bing.com/ck/a?" in u:
        m = re.search(r"[?&]u=a1([A-Za-z0-9_-]+)", u)
        if m:
            s = m.group(1) + "=" * (-len(m.group(1)) % 4)
            try: return base64.urlsafe_b64decode(s).decode("utf-8", "replace")
            except Exception: pass
    return u
try:
    body = get("https://www.bing.com/search?q=" + urllib.parse.quote(q) + "&setlang=en")
    out = []
    for blk in re.split(r'(?=<li class="b_algo")', body)[1:]:
        m = re.search(r"<h2[^>]*>\s*<a[^>]*href=\"([^\"]+)\"[^>]*>(.*?)</a>", blk, re.S)
        if not m: continue
        p = re.search(r'<p class="b_lineclamp[^"]*"[^>]*>(.*?)</p>', blk, re.S)
        out.append("- " + clean(m.group(2)) + "\n  " + blink(html.unescape(m.group(1))) + "\n  " + (clean(p.group(1))[:300] if p else ""))
        if len(out) >= n: break
    print("\n".join(out) if out else "no results")
except Exception as e:
    print("search error:", e)
PY
