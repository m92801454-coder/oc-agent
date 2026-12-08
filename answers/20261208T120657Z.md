<!-- run 48056266666 -->
# Answer

- run: [48056266666](https://github.com/m92801454-coder/oc-agent/actions/runs/48056266666)
- at: 20261208T120657Z
- model: freeagg/auto-coding

## Task

```
اقرأ ملف README.md في الريبو وقولي في 3 سطور بالمصري الريبو ده بيعمل إيه وإزاي أشغله.
```

## Answer

I'll read the README first.
الريبو ده بيشغّل agent بتاع OpenCode جوه GitHub Actions على endpoint مجاني متوافق مع OpenAI (من غير أي API key)، والرد بيتكتب ويتحفظ في الريبو في `answer.md` وكمان نسخة في `answers/<وقت UTC>.md`.

بتشغّله من تبويب Actions → اختار **oc-task → Run workflow** واملأ خانة `task` (وoptional `model`)، أو بـ API عبر `POST .../actions/workflows/oc-task.yml/dispatches` مع `ref` و`inputs`، وبعدها تقرا الناتج من `answer.md`.

الموديل الافتراضي `freeagg/auto-coding`، وفيه بدائل زي `auto-long` و`auto` وموديلات محددة (DeepSeek، GLM، Qwen) — والـ endpoint مش محتاج مفتاح، أي string يشتغل مكانه.

tokens: in=4804 out=58 cost=0
tokens: in=5533 out=206 cost=0
