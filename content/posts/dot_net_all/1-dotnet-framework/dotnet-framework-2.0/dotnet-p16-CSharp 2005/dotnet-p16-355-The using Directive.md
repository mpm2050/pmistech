---
url: dotnet-p16-355
title: Dot NET
chapters:
  - 16 Introduction to CSharp 2005
subtitle: '355: The using Directive'
description: 'In this post we will see about - 355: The using Directive'
categories:
  - Dot Net
tags:
  - using
  - Directive
companies: []
date: 2018-12-19 09:00:00
lastmod: 2018-12-19 09:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: false
---


1. Use indirective is useable Call methodss Without typing their fully qualified name 
2. because these names quite long and unwieldy The using directory provides an easier way which makes it possible to use all the types of namespace without qualification here's syntax working with namespaces by using the using directory

```plain
using namespace;
```


```plain
using namespace1,namespace2, .. , namespaceN;
```

{{<github-code
    repo="mpm2050/pmistech-samplecodes"
    branch="main"
    file="DotNetCSharp/dotnet-p16-355/Program.cs"
    lang="csharp"
>}}

after using the using directive we can able to remove the fully qualified name.

{{<github-code
    repo="mpm2050/pmistech-samplecodes"
    branch="main"
    file="DotNetCSharp/dotnet-p16-355-v2/Program.cs"
    lang="csharp"
>}}

## Alias for a namespace

```plain
using identifier = namespace;
```