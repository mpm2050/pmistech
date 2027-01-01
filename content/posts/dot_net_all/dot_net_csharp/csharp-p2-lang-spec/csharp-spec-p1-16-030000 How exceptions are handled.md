---
url: csharp-spec-p1-16-030000
title: CSharp Specification
chapters:
  - CSharp Specification
subtitle: 16-030000 How exceptions are handled
description: In this post We know about **16-030000 How exceptions are handled**
categories:
  - Dot Net
tags:
  - reference
  - value
companies: []
date: 2013-10-28 15:00:00
lastmod: 2013-10-28 15:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

- Exceptions are handled by a try statement 
- When an exception occurs, the system searches for the nearest catch clause that can handle the exception, as determined by the run-time type of the exception

If no matching catch clause is found, one of two things occurs:

1. If the search for a matching catch clause reaches a static constructor (§10.12) or static field initializer, then a System.TypeInitializationException is thrown at the point that triggered the invocation of the static constructor. The inner exception of the System.TypeInitializationException contains the exception that was originally thrown.
2. If the search for matching catch clauses reaches the code that initially started the thread, then execution of the thread is terminated. The impact of such termination is implementation-defined.
