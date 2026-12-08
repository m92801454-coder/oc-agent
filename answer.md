<!-- run 48056581189 -->
# Answer

- run: [48056581189](https://github.com/m92801454-coder/oc-agent/actions/runs/48056581189)
- at: 20261208T120908Z
- model: freeagg/auto-coding

## Task

```
اكتب ملف demo.py فيه دالة is_prime(n) ودالة primes_upto(n) بترجع كل الأعداد الأولية لحد n، وكمان دالة main بتطبع أول 10 أعداد أولية. بعد كده شغّل python3 demo.py وتأكد إن الناتج صح، وسيبه في الريبو.
```

## Answer

تم إنشاء `demo.py` وتشغيله والتأكد من الناتج، وتم عمل commit بيه في الريبو.

**المحتوى:**
- `is_prime(n)` — بترجع `True` لو العدد أولي، وبترفض الأعداد الأقل من 2 والأعداد الزوجية، وبتحاول القسمة على الأعداد الفردية لحد الجذر التربيعي (كفاءة أحسن من الحلقة على كل الأعداد).
- `primes_upto(n)` — بترجع list بكل الأعداد الأولية لحد `n` شاملة.
- `main()` — بتطبع أول 10 أعداد أولية.

**ناتج التشغيل `python3 demo.py`:**
```
First 10 primes: [2, 3, 5, 7, 11, 13, 17, 19, 23, 29]
```

**اختبارات إضافية عدّت كلها** (حالات الطرف: 0، 1، السالب، الأعداد المركبة، و`primes_upto` عند 1 و2 و10 و30):
```
all checks passed
```

الملف متسجّل في الريبو في commit `faddcef` باسم "Add demo.py with prime helpers".

tokens: in=105 out=40 cost=0
tokens: in=386 out=256 cost=0
tokens: in=660 out=41 cost=0
tokens: in=107 out=194 cost=0
tokens: in=316 out=51 cost=0
tokens: in=672 out=49 cost=0
tokens: in=96 out=81 cost=0
tokens: in=359 out=288 cost=0
