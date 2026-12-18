---
url: wcf-p1-0004-01
title: Dot NET
chapters:
  - WCF
subtitle: 0004-01 Fundamental - EndPoint Contract Types
description: இங்கு நாம் 0004-01 Fundamental - EndPoint Contract Types பற்றி அறிவோம்
categories:
  - WCF
tags:
  - wcf
companies: []
date: 2018-04-02 09:00:00
lastmod: 2018-04-02 09:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
---

## What
- WCF Service expose collection of endpoints
- Each endpoint is a portal for cummunicating with the world
- All comunication takes place is endpoints
## Components of EndPoint
## Usage
```goat
           .--- Address      .------- Service
           |                 |
EndPoint --+--- Binding      +------- Data
           |                 |
           .--- Contract ----+------- Message
                             |
                             +------- Policy and Binding
                               
```
