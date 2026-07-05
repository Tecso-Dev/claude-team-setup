# PDF export & deployment

## Exporting the PDF

### Option A — Print-to-PDF (matches the web CV exactly) — RECOMMENDED
The `web-cv-template.html` includes an `@media print` block that:
- disables animations and reveals all content,
- switches to a light, ink-friendly theme,
- sets A4 page size with sensible margins,
- avoids page breaks inside cards.

Steps:
1. Open the generated `web-cv.html` in Chrome.
2. `Cmd/Ctrl + P` → Destination: **Save as PDF** → Margins: **Default** → enable **Background graphics** only if you want the accent color bar (usually leave OFF for ATS).
3. Save as `cv.pdf`.

To automate: use the Claude-in-Chrome extension to open the file and trigger print, or a headless renderer (e.g. `wkhtmltopdf web-cv.html cv.pdf`, or Playwright `page.pdf({ format: 'A4', printBackground: false })`).

### Option B — Dedicated ATS-friendly document
For applications that go through Applicant Tracking Systems, generate a separate clean document from the SAME JSON:
- Invoke `anthropic-skills:pdf` or `anthropic-skills:docx`.
- Rules: single column, no text-in-images, standard section headings (Summary, Experience, Skills, Education), selectable text, no icons carrying meaning. This maximizes machine-parseability.

Keep BOTH: the web/print PDF for humans, the ATS PDF/DOCX for robots.

## Deploying the web CV

It's a single static HTML file — host anywhere:

**Vercel (CLI):**
```
vercel --prod           # from the folder containing web-cv.html (rename to index.html)
```

**Netlify (drag-drop or CLI):**
```
netlify deploy --prod --dir .
```

**GitHub Pages:**
1. Put `index.html` in a repo (or `/docs`).
2. Settings → Pages → deploy from branch.
3. Optional custom domain (e.g. a new cv subdomain) via a `CNAME` file.

Note: the previous `cv.tecso.team` domain is no longer available to Sobhan — pick a new subdomain or use the platform's default URL.

## Bilingual / RTL note
For Farsi content, set `dir="rtl"` on the relevant blocks and prefer a font with good Persian coverage (e.g. Vazirmatn). The template's typography variables make this a one-line change.
