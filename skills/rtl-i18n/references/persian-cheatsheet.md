# Persian (Farsi) localization cheatsheet

## ZWNJ — نیم‌فاصله (U+200C) — the #1 Persian typography mistake
Persian uses a zero-width non-joiner inside many words. Without it, words render glued or broken:

| Wrong | Right | Meaning |
|---|---|---|
| می روم / میروم | می‌روم | I go (mi + verb ALWAYS takes ZWNJ) |
| کتاب ها | کتاب‌ها | books (plural ها) |
| بی نهایت | بی‌نهایت | infinite (بی prefix) |

Rules of thumb: `می` and `نمی` verb prefixes, plural `ها`, suffix `تر/ترین`, prefix `بی/هم` → ZWNJ.
- HTML entity: `&zwnj;` · JS: `'‌'` · Mac keyboard (Persian layout): Shift+Space (varies).
- NEVER strip U+200C in sanitizers/search normalizers — normalize it, don't delete it (for search, map ZWNJ→ZWNJ and also match with it removed).

## Digits

```js
// Display: Persian digits
new Intl.NumberFormat('fa-IR').format(1250000)        // ۱٬۲۵۰٬۰۰۰
// Currency (Toman is cultural, Rial is official — sites usually show Toman)
new Intl.NumberFormat('fa-IR').format(2500000) + ' تومان'
// Parse input accepting BOTH digit sets:
const toLatin = s => s.replace(/[۰-۹]/g, d => '۰۱۲۳۴۵۶۷۸۹'.indexOf(d))
                     .replace(/[٠-٩]/g, d => '٠١٢٣٤٥٦٧٨٩'.indexOf(d)); // Arabic-Indic too
```
Keep Latin digits for: code, OTP/phone inputs (or auto-convert), technical IDs.

## Dates — Jalali (Shamsi) calendar

```js
// Display only — zero dependencies:
new Intl.DateTimeFormat('fa-IR-u-ca-persian', { dateStyle: 'full' }).format(new Date())
// → «شنبه ۱۴ تیر ۱۴۰۵»
// Date math / pickers / parsing: use a library
//   npm i date-fns-jalali   (drop-in date-fns API)
//   npm i jalaali-js        (tiny converter)
```
Weekend in Iran = Thursday/Friday (weekend UI, "business days" logic). Week starts Saturday (شنبه).

## Common broken-rendering fixes

| Symptom | Cause | Fix |
|---|---|---|
| «سلام Vue!» punctuation jumps to wrong side | bidi algorithm | wrap mixed fragment in `<bdi>` or add `&rlm;` after it |
| Persian text has gaps between letters | `letter-spacing` > 0 | force `letter-spacing: 0` for fa |
| Words look disconnected/boxy | font lacks Persian glyphs | Vazirmatn + correct `unicode-range` |
| Numbers appear LTR-jumbled in RTL sentence | naked numbers are neutral | fine usually; if broken, wrap in `<bdi>` |
| URL/email reversed visually | neutral chars in RTL context | `<bdi dir="ltr">user@site.com</bdi>` |
| Ellipsis/quotes on wrong side | ASCII quotes are neutral | use «گیومه» for Persian quotes |

## Persian UX micro-details that signal quality
- «گیومه» quotation marks, not "quotes".
- ویرگول فارسی «،» (U+060C) not comma, «؛» semicolon, «؟» question mark.
- Form validation messages in Persian with Persian digits.
- Placeholder names: use Iranian examples (علی رضایی، تهران) in fa locale.
- Tone: Persian web copy defaults to polite plural (شما + دوم شخص جمع).
- Search: normalize ي→ی and ك→ک (Arabic vs Persian yeh/kaf — a classic data bug with copy-pasted text).

## SEO for fa
- `<html lang="fa" dir="rtl">`, per-locale URLs (`/fa/`), `hreflang="fa"` + `hreflang="en"` alternates.
- Translate meta/OG; Persian keywords differ from literal translations — research actual FA search phrasing.
- Persian slug choice: transliterated-Latin slugs are safer for sharing; UTF-8 Persian slugs work but encode uglily in some apps.
