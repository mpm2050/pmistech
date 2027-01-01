---
url: wcf-p1-0004-02
title: Dot NET
chapters:
  - WCF
subtitle: 0004-02 WCF ARCHITECTURE ServiceRuntime
description: In this post We know about **0004-02 WCF ARCHITECTURE ServiceRuntime**
categories:
  - WCF
tags:
  - wcf
companies: []
date: 2025-05-03 15:00:00
lastmod: 2025-05-03 15:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

```mermaid
flowchart TB
   
    subgraph wcf["WCF Architecture"]
    
    subgraph applayer["Application"]
        APP1[Application 1]
        APP2[Application 2]        
    end
    subgraph contractlayer["Contracts"]
        A[Data]
        B[Message]
        sv[Service]
        pb[Policy & Binding]
    end
    subgraph servicelayer["Service Runtime"]
    direction TB
    subgraph servicelayer1
        tb[Throttling Behavior] 
        eb[Error Behaviort] 	
        mb[Metadata Behavior] 	
        ib[Instance Behavior] 	
    end
    subgraph servicelayer2
        txb[Transaction Behavior] 
        db[Dispatch Behavior] 	
        cb[Concurrency Behavior] 
        end
    end
    subgraph messagelayer["Messaging"]
        tc[Transport Channels]
        pc[Protocol Channels] 
    end
    subgraph hostinglayer["Activation & Hosting"]
        iis[IIS] 						
        was[Windows Activation Service] 
        sh[Self-hosting] 				
        ws[Windows Service] 	
    end
   
     applayer --> contractlayer
     contractlayer --> servicelayer
     servicelayer --> messagelayer
     messagelayer --> hostinglayer
end
```
