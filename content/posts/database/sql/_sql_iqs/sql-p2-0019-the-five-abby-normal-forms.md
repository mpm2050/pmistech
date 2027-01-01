---
url: sql-p2-0019
title: SQL Practical
chapters:
  - SQL Practical
subtitle: The Five Abby-Normal Forms
description: In this post We know about **The Five Abby-Normal Forms**
categories:
  - SQL
tags:
  - தரவுத்தள
  - இயல்பாக்கம்
companies: []
date: 2015-06-15 03:00:00
lastmod: 2015-06-15 03:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

Here’s a list of the original definitions of the five normal forms, in the original Greek, as formulated by C. J. Date in his classic book, An Introduction to Database Systems (Addison-Wesley, 1974):First Normal Form (1NF): A relation R is in first normal form (1NF) if and only if all underlying domains contain atomic values only.Second Normal Form (2NF): A relation R is in second normal form (2NF) if and only if it is in 1NF and every nonkey attribute is fully dependent on the primary key.Third Normal Form (3NF): A relation R is in third normal form (3NF) if and only if it is in 2NF and every nonkey attribute is nontransitively dependent on the primary key.Fourth Normal Form (4NF): A relation R is in fourth normal form (4NF) if and only if, whenever there exists an MVD in R, say A➪➪B, then all attributes of R are also functionally dependent on A (that is, A➪X for all attributes X of R). (An MVD is a multivalued dependence.)Fifth Normal Form (5NF): A relation R is in fifth normal form (5NF) — also called projection-join normal form (PJ/NF) — if and only if every join dependency in R is implied by the candidate keys of R.
