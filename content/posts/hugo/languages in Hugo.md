---
url: hugo-p1-0001
title: HUGO
chapters:
  - Entity Framework
subtitle: 0001 Hugo
description: In this post We know about **0001 Hugo**
categories:
  - Entity Framework
tags:
  - Entity Framework
companies: []
date: 2007-07-18 00:00:00
lastmod: 2007-07-18 00:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

Hugo supports multilingual websites natively. You can maintain your **.NET Basic pages in English and Tamil (or any other language)** without duplicating your Hugo templates.

For example:

- English: `.Net Basic : 0002 Assemblies`
- Tamil: `.Net அடிப்படைகள் : 0002 Assemblies`

## 1. Configure languages in Hugo

In `hugo.toml`:

```toml
defaultContentLanguage = "en"
defaultContentLanguageInSubdir = true

[languages]

  [languages.en]
    languageName = "English"
    weight = 1
    title = ".NET Basic"

  [languages.ta]
    languageName = "தமிழ்"
    weight = 2
    title = ".NET அடிப்படைகள்"
```

## 2. Create translated content files

Suppose your existing English page is:

```text
content/
    dot-net-basic-0002.md
```

Create language-specific files:

```text
content/
    dot-net-basic-0002.en.md
    dot-net-basic-0002.ta.md
```

### English

`dot-net-basic-0002.en.md`

```yaml
---
title: ".NET Basic : 0002 Assemblies"
date: 2026-11-21
---
```

### Tamil

`dot-net-basic-0002.ta.md`

```yaml
---
title: ".NET அடிப்படைகள் : 0002 Assemblies"
date: 2026-11-21
---
```

Both files represent the same page in different languages.

## 3. Generate language-specific URLs

Hugo automatically generates language-specific URLs.

```text
/en/dot-net-basic-0002/
/ta/dot-net-basic-0002/
```

## 4. Add a language switcher

You can add a language switcher to your Hugo template.

```html
{{ range .Translations }}
    <a href="{{ .RelPermalink }}">
        {{ .Language.LanguageName }}
    </a>
{{ end }}
```

For example:

- English
- தமிழ்

The links automatically point to the corresponding translated page.

## 5. Display available languages

You can also display all configured languages:

```html
{{ range .AllTranslations }}
    <a href="{{ .RelPermalink }}">
        {{ .Language.LanguageName }}
    </a>
{{ end }}
```

## 6. Important: Translation relationship

Hugo identifies translations using the original filename.

For example:

| Language | Filename |
|---|---|
| English | `dot-net-basic-0002.en.md` |
| Tamil | `dot-net-basic-0002.ta.md` |
| Hindi | `dot-net-basic-0002.hi.md` |

All three files belong to the same logical page.

---

### My recommendation

For your .NET Basic documentation, I recommend this structure:

```text
content/
├── en/
│   ├── dot-net-basic-0001.md
│   ├── dot-net-basic-0002.md
│   └── dot-net-basic-0003.md
│
└── ta/
    ├── dot-net-basic-0001.md
    ├── dot-net-basic-0002.md
    └── dot-net-basic-0003.md
```

This is an alternative directory-based multilingual organization, using Hugo's language configuration and content directories.

**One important consideration:** Hugo handles language organization, URL generation, and page relationships. It does not automatically translate English content into Tamil. You need to provide the translated Markdown content or use a translation API/workflow.

I can also show you how to build an English ↔ Tamil translation workflow for all your existing .NET Basic chapters while preserving their original URLs and chapter navigation.