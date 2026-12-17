---
url: rabbitmq-p03-034
title: RabbitMQ
chapters:
  - 03 Architecture and Messaging
subtitle: '034: Enterprise messaging'
description: 'இங்கு நாம் 034: Enterprise messaging பற்றி அறிவோம்'
categories:
  - Message Broker
  - RabbitMQ
tags:
  - reference
  - value
date: 2026-12-12 00:59:08
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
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