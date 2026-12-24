---
url: rabbitmq-p03-034
title: RabbitMQ
chapters:
  - 03 Architecture and Messaging
subtitle: '034: Enterprise messaging'
description: 'In this post we will see about - 034: Enterprise messaging'
categories:
  - Message Broker
  - RabbitMQ
tags:
  - reference
  - value
companies: []
date: 2025-09-29 06:00:00
lastmod: 2025-09-29 06:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

```mermaid
flowchart   
    subgraph wcf["Sample financial application before message broker"]
    
    direction TB

    A[CRM App] <--> B
    B[ERP App] <--> C
    C[Inventory] <--> D
    D[Sales order] <--> A
    A <--> C
    B <--> D
    
    
end
```

```mermaid
flowchart   
    subgraph wcf["Sample financial application after message broker"]
    
    direction TB

    A[CRM App] <--> MB[Message Broker]
    B[ERP App] <--> MB
    C[Inventory] <--> MB
    D[Sales order] <--> MB
    
    
end
```