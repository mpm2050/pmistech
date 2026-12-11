---

url: wcf-p1-0001-03
title: "Dot Net WCF"
subtitle: 0001-03 Fundamental - EndPoint Binding
date: 2012-04-11 01:15:20
description: ""
chapters: 
 - WCF
categories:
 - WCF
tags:
 - wcf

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
