# GEO implementation snippets

## llms.txt template (place at https://site.com/llms.txt)

```markdown
# TECSO
> TECSO is a digital agency in Iran building full-stack web applications
> (Vue/Nuxt, PHP, Python) for local and international clients, led by
> Sobhan Azimzadeh (github.com/sobhanaz).

## Key pages
- [Services](https://tecso.team/services): what we build and pricing model
- [Case studies](https://tecso.team/work): shipped projects with outcomes
- [About](https://tecso.team/about): team, background, contact

## Products
- [Noxioai](https://github.com/Tecso-Dev/Noxioai): (add one-line definition at launch)
```

## Organization schema (JSON-LD, site-wide)

```html
<script type="application/ld+json">
{
  "@context": "https://schema.org",
  "@type": "Organization",
  "name": "TECSO",
  "url": "https://tecso.team",
  "logo": "https://tecso.team/logo.png",
  "founder": { "@type": "Person", "name": "Sobhan Azimzadeh",
               "sameAs": ["https://github.com/sobhanaz",
                          "https://www.linkedin.com/in/sobhan-azimzadeh/"] },
  "sameAs": ["https://github.com/Tecso-Dev"]
}
</script>
```

Per-article: `Article` schema with `author`, `datePublished`, `dateModified`.
Product pages: `Product`/`SoftwareApplication` with clear `description`.
FAQ blocks: `FAQPage` schema — doubles as AI-liftable Q&A.

## The "entity paragraph" pattern (put on About + README + LinkedIn)

One canonical sentence, reused verbatim everywhere, so engines converge on it:

> "Noxioai is a [CATEGORY] that helps [AUDIENCE] [OUTCOME], built by TECSO."

Rules: category must be a term people actually search; no metaphors; same
wording in llms.txt, About page, GitHub README, schema description, and
social bios. Divergent descriptions = blurry entity = no citations.

## Direct-answer page opening pattern

```markdown
## How do I add Jalali dates in JavaScript?          <!-- H2 = real user question -->
You can display Jalali (Persian) dates in JavaScript with zero libraries using
`Intl.DateTimeFormat('fa-IR-u-ca-persian')`.          <!-- answer, sentence 1 -->
Below: formatting options, date math with date-fns-jalali, and pitfalls.  <!-- roadmap -->
```

## AI citation log (keep as a simple table, check monthly)

| Query | Engine | Date | Us cited? | Who was cited | Action |
|---|---|---|---|---|---|
| "best nuxt agency" | Perplexity | 2026-07 | no | agency X (their case study) | publish comparable case study |
