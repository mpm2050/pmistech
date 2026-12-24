---
url: hugo-p1-0002
title: HUGO
chapters:
  - HUGO Basics
subtitle: 0002 Hugo Theme creation
description: Learn about hugo theme creation
categories:
  - HUGO
  - Themes
tags:
  - Hugo
companies: []
date: 2007-07-14 09:00:00
lastmod: 2007-07-14 09:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---


Hugo themes are built using **HTML, CSS, JavaScript and Go Templates**.

I recommend creating a custom theme that supports technical articles, code highlighting, categories, tags, pagination and responsive layouts.

# 1. Understand Hugo theme architecture

A Hugo theme generally contains the following structure:

```goat
themes/
└── pmistech/
    │
    ├── archetypes/
    │   └── default.md
    │
    ├── assets/
    │   ├── css/
    │   │   └── main.css
    │   └── js/
    │       └── main.js
    │
    ├── layouts/
    │   ├── _default/
    │   │   ├── baseof.html
    │   │   ├── list.html
    │   │   └── single.html
    │   │
    │   ├── partials/
    │   │   ├── header.html
    │   │   ├── footer.html
    │   │   ├── sidebar.html
    │   │   └── head.html
    │   │
    │   ├── shortcodes/
    │   │
    │   ├── index.html
    │   └── 404.html
    │
    ├── static/
    │   ├── images/
    │   └── fonts/
    │
    └── theme.toml
```

# 2. Create your own theme using VS Code

Open your existing Hugo project.

Open the VS Code terminal:

```powershell
cd themes

hugo new theme pmistech
```

Hugo generates a basic theme structure.

Your project becomes:

```goat
PMisTECH/
│
├── content/
├── layouts/
├── static/
├── assets/
├── themes/
│   └── pmistech/
│
└── hugo.toml
```

# 3. Configure Hugo to use your theme

Open `hugo.toml`.

Add:

```toml
theme = "pmistech"
```

If you are using an older Hugo configuration format, the equivalent setting can be placed in `config.yaml`.

# 4. Understand the most important theme files

### A. baseof.html

Location:

`themes/pmistech/layouts/_default/baseof.html`

This is the master layout of your theme.

```html
<!DOCTYPE html>
<html lang="{{ site.Language.LanguageCode }}">

<head>
    {{ partial "head.html" . }}
</head>

<body>

    {{ partial "header.html" . }}

    <main>
        {{ block "main" . }}{{ end }}
    </main>

    {{ partial "footer.html" . }}

</body>
</html>
```

Think of `baseof.html` as the master template.

### B. head.html

Location:

`themes/pmistech/layouts/partials/head.html`

```html
<meta charset="UTF-8">

<meta name="viewport"
      content="width=device-width, initial-scale=1">

<title>
    {{ if .IsHome }}
        {{ site.Title }}
    {{ else }}
        {{ .Title }} | {{ site.Title }}
    {{ end }}
</title>

{{ $css := resources.Get "css/main.css" }}

{{ if $css }}
    <link rel="stylesheet" href="{{ $css.RelPermalink }}">
{{ end }}
```

### C. header.html

Location:

`themes/pmistech/layouts/partials/header.html`

```html
<header class="site-header">

    <div class="container">

        <a href="{{ site.Home.RelPermalink }}">
            {{ site.Title }}
        </a>

        <nav>
            <a href="/">Home</a>
            <a href="/posts/">Articles</a>
            <a href="/categories/">Categories</a>
            <a href="/tags/">Tags</a>
        </nav>

    </div>

</header>
```

### D. single.html

Location:

`themes/pmistech/layouts/_default/single.html`

This displays individual articles.

```html
{{ define "main" }}

<article class="article">

    <h1>{{ .Title }}</h1>

    <div class="article-meta">
        {{ .Date.Format "January 02, 2006" }}
    </div>

    <div class="article-content">

        {{ .Content }}

    </div>

</article>

{{ end }}
```

### E. list.html

Location:

`themes/pmistech/layouts/_default/list.html`

This displays lists of articles.

```html
{{ define "main" }}

<h1>{{ .Title }}</h1>

{{ range .Paginator.Pages }}

    <article>

        <h2>
            <a href="{{ .RelPermalink }}">
                {{ .Title }}
            </a>
        </h2>

        <p>{{ .Summary }}</p>

    </article>

{{ end }}

{{ template "_internal/pagination.html" . }}

{{ end }}
```

# 5. Create your CSS

Location:

`themes/pmistech/assets/css/main.css`

```css
body {
    margin: 0;
    font-family: Arial, sans-serif;
    line-height: 1.6;
}

.container {
    max-width: 1200px;
    margin: auto;
    padding: 15px;
}

.site-header {
    background: #222;
    color: white;
    padding: 15px;
}

.site-header a {
    color: white;
    text-decoration: none;
    margin-right: 15px;
}

.article {
    max-width: 900px;
    margin: 30px auto;
    padding: 20px;
}

.article-content {
    line-height: 1.8;
}

pre {
    overflow-x: auto;
    padding: 15px;
}
```

# 6. Create a homepage

Location:

`themes/pmistech/layouts/index.html`

```html
{{ define "main" }}

<div class="container">

    <h1>{{ site.Title }}</h1>

    <p>{{ site.Params.description }}</p>

    <h2>Latest Articles</h2>

    {{ range first 10 (where site.RegularPages "Section" "posts") }}

        <article>

            <h3>
                <a href="{{ .RelPermalink }}">
                    {{ .Title }}
                </a>
            </h3>

            <p>{{ .Summary }}</p>

        </article>

    {{ end }}

</div>

{{ end }}
```

# 7. Test your custom theme

Run:

```bash
hugo server
```

Open:

```goat
http://localhost:1313/
```

When you modify the theme files, Hugo automatically rebuilds the website.

---

# 8. Theme development vs website development

One important Hugo concept is that you can maintain your website and theme independently.

For example:

```goat
PMisTECH/
│
├── content/
├── layouts/
├── static/
├── assets/
├── themes/
│   └── pmistech/
│
└── hugo.toml
```

Hugo uses the following template lookup priority:

1. Project-level `layouts/`
2. Theme-level `layouts/`

This means you can override a theme template without modifying the original theme.

For example:

```goat
PMisTECH/
│
├── layouts/
│   └── _default/
│       └── single.html
│
└── themes/
    └── pmistech/
        └── layouts/
            └── _default/
                └── single.html
```

The project's `single.html` takes precedence.

This is particularly useful when developing and customizing themes.

---

# 9. Recommended architecture for PMisTECH

I would organize your project like this:

| Component | Responsibility |
|---|---|
| `content/` | Blog articles |
| `assets/` | CSS, JS and images requiring processing |
| `static/` | Public files and downloads |
| `layouts/` | Website-specific template overrides |
| `themes/pmistech/` | Your reusable theme |
| `data/` | Navigation and configuration data |
| `archetypes/` | Default Markdown templates |

### Additional features worth implementing

For a technical tutorial website, your custom theme could support:

1. Responsive navigation.
2. Left sidebar with categories.
3. Right sidebar with table of contents.
4. Previous and Next chapter navigation.
5. Related articles.
6. Code syntax highlighting.
7. Copy code button.
8. Light/Dark mode.
9. Search functionality.
10. GitHub sample project integration.

### One important recommendation

Keep your custom theme in a separate GitHub repository eventually:

```goat
GitHub
│
├── PMisTECH
│   └── Hugo website
│
└── hugo-theme-pmistech
    └── Reusable Hugo theme
```

You can integrate it into your blog using a Git submodule:

```bash
git submodule add https://github.com/yourusername/hugo-theme-pmistech.git themes/pmistech
```

This allows you to reuse the same theme across multiple Hugo websites.

**My suggestion:** Develop `pmistech` as an independent Hugo theme rather than putting all your layouts directly in the main website. It will make future maintenance, customization and reuse much easier.