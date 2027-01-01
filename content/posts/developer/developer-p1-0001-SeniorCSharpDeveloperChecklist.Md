---
url: developer-p1-0001
title: PM Developer
chapters:
  - PM Developer
subtitle: Senior C# Developer Checklist
description: In this post We know about **Senior C# Developer Checklist**
categories:
  - Developer
tags:
  - SRP
  - OCP
  - DIP
companies: []
date: 2006-11-09 21:00:00
lastmod: 2006-11-09 21:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
## ★ Senior C# Developer Checklist
what separates senior code from working code
✓ Before opening a PR, can you say yes to these?
* Every class has ONE clear responsibility (SRP)
* New behavior was added via extension, not risky edits (OCP)
* Dependencies are injected, not `new`'d inside the class (DIP)
* No magic numbers, no deeply nested ifs, guard clauses used
* Async code never blocks with .Result/.Wait()
* Shared mutable state is properly synchronized
* Exceptions are caught specifically, logged with context, never swallowed silently
* All user input is validated server-side
* No secrets, connection strings, or API keys in source control
* SQL access is parameterized or via ORM — never string-built
* Tests cover the behavior, not just the happy path
* You measured before optimizing — no premature optimization
## ★ The senior mindset shift
- Junior devs ask "does this work?" Senior devs ask "does this work, stay correct under concurrent/edge-case load, remain readable in 2 years, and fail safely when something goes wrong?"