---
url: "rabbitmq-p03-034"
title: "RabbitMQ"
subtitle: "034: Enterprise messaging"
date: "2026-12-12 00:59:08"
description: ""
chapters:
  - "Architecture and Messaging"
categories:
  - "Dot Net"
tags:
  - "reference"
  - "value"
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