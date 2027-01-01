---
url: wcf-p1-0000
title: Dot NET
chapters:
  - WCF
subtitle: What is WCF
description: In this post We know about **What is WCF**
categories:
  - WCF
tags:
  - wcf
companies: []
date: 2025-03-17 12:00:00
lastmod: 2025-03-17 12:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

## What
- Create Network distributed services
- A Service Oriented technology
- Interoperability is fundametal of WCF
- WCF Provides a common platform for all .Net communication
- Interoperability is main feature
## Usage
```goat
      .--- Build     ---.
      |                 |
WCF --+--- Configure ---+--- Distributed services
      |                 |
      .--- Deploy    ---.
```
```goat
                   .--- Webservice --.
                   |                 |
Interoperability --+--- Remoting ----+
                   |                 |
                   +--- MSMQ    -----+
                   |                 |
                   .--- COM+    -----.
       .---> WSE 
       |             
 WCF --+---> Messaging
       |             
       +---> .Net Remoting
       |                 
       .---> Enterprise services
       |
       .---> ASMX (Interop with other platform)
```
## Advantage
- Smoothly interoperable with other services easy while compare to the .Net Remoting
- Small change in WCF configuration will create / chaging Security binding is very easy
## Disadvantages
- Making correct frsign for the requirement is littelbit difficult
