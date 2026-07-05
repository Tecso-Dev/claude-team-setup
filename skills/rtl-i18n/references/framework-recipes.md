# Framework recipes — RTL + i18n

## Nuxt 3/4 (@nuxtjs/i18n) — Sobhan's primary stack

```bash
npx nuxi module add i18n
```

```ts
// nuxt.config.ts
export default defineNuxtConfig({
  modules: ['@nuxtjs/i18n'],
  i18n: {
    locales: [
      { code: 'en', language: 'en-US', name: 'English', dir: 'ltr', file: 'en.json' },
      { code: 'fa', language: 'fa-IR', name: 'فارسی',  dir: 'rtl', file: 'fa.json' },
    ],
    defaultLocale: 'en',
    strategy: 'prefix_except_default',   // /about + /fa/about — best for SEO
    lazy: true,
    langDir: 'locales',
    detectBrowserLanguage: { useCookie: true, cookieKey: 'i18n_locale', fallbackLocale: 'en' },
  },
})
```

```vue
<!-- app.vue — dir/lang follow locale automatically -->
<script setup>
const head = useLocaleHead({ addDirAttribute: true, addSeoAttributes: true })
</script>
<template>
  <Html :lang="head.htmlAttrs.lang" :dir="head.htmlAttrs.dir">
    <Body><NuxtLayout><NuxtPage /></NuxtLayout></Body>
  </Html>
</template>
```

```vue
<!-- Language switcher -->
<script setup>
const { locales, setLocale } = useI18n()
</script>
<template>
  <button v-for="l in locales" :key="l.code" @click="setLocale(l.code)">{{ l.name }}</button>
</template>
```

`useLocaleHead` with `addSeoAttributes` emits `hreflang` alternates automatically.

## Vue 3 without Nuxt (vue-i18n v9+)

```ts
import { createI18n } from 'vue-i18n'
import en from './locales/en.json'
import fa from './locales/fa.json'

const i18n = createI18n({ legacy: false, locale: 'en', fallbackLocale: 'en', messages: { en, fa } })
app.use(i18n)

// react to locale change
watch(() => i18n.global.locale.value, (loc) => {
  document.documentElement.lang = loc
  document.documentElement.dir = loc === 'fa' ? 'rtl' : 'ltr'
}, { immediate: true })
```

## Next.js App Router (next-intl)

```ts
// app/[locale]/layout.tsx
import { getLangDir } from 'rtl-detect' // or hardcode: fa/ar/he => 'rtl'
export default async function LocaleLayout({ children, params: { locale } }) {
  const dir = ['fa','ar','he'].includes(locale) ? 'rtl' : 'ltr'
  return <html lang={locale} dir={dir}><body>{children}</body></html>
}
```
Middleware from next-intl handles `/fa/...` prefixes and detection. Messages in `messages/fa.json`.

## react-i18next (SPA)

```ts
i18n.on('languageChanged', (lng) => {
  document.documentElement.lang = lng
  document.documentElement.dir = i18n.dir(lng) // built-in rtl detection
})
```

## Tailwind CSS

- Tailwind v3.3+ has logical utilities built in: `ms-4 me-2 ps-6 pe-3 start-0 end-0 text-start rounded-s-lg`.
- Ban physical ones in bilingual projects; lint idea: `grep -rnE 'class="[^"]*\b(ml|mr|pl|pr|left|right|text-left|text-right)-' src/`.
- Exceptions per-direction: `rtl:rotate-180`, `ltr:pr-2` variants.

## Fonts (Persian)

```css
/* Vazirmatn variable font — subset for performance */
@font-face {
  font-family: 'Vazirmatn';
  src: url('/fonts/Vazirmatn[wght].woff2') format('woff2-variations');
  font-weight: 100 900;
  font-display: swap;
  unicode-range: U+0600-06FF, U+200C-200E, U+2010-2011, U+FB8A, U+FE80-FEFC; /* Arabic block + ZWNJ */
}
html[lang="fa"] { font-family: 'Vazirmatn', 'Inter', sans-serif; letter-spacing: 0; line-height: 1.75; }
```
Google Fonts also serves Vazirmatn if self-hosting is not desired.

## CSS direction-aware transforms

```css
:root { --dir: 1; }
[dir="rtl"] { --dir: -1; }
.slide-in { transform: translateX(calc(var(--dir) * 40px)); }
.icon-directional { scale: 1 1; }
[dir="rtl"] .icon-directional { scale: -1 1; }
```
