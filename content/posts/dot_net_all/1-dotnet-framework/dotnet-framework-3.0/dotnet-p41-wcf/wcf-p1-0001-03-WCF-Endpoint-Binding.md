---
url: wcf-p1-0001-03
title: Dot NET
chapters:
  - WCF
subtitle: 0001-03 Fundamental - EndPoint Binding
description: In this post We know about **0001-03 Fundamental - EndPoint Binding**
categories:
  - WCF
tags:
  - wcf
companies: []
date: 2025-04-01 00:00:00
lastmod: 2025-04-01 00:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

## What
- WCF Service Bindibg descripes how client will communicate with service
- Able to mention the protocal type based on need requiremnt
```mermaid
classDiagram
      class WCFBinding{          
          +Yransport()
          +Encoding(Optional)
		  +Protocol(Optional)
      }
```
