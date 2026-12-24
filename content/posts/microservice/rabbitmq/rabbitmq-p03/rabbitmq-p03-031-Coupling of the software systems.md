---
url: rabbitmq-p03-031
title: RabbitMQ
chapters:
  - 03 Architecture and Messaging
subtitle: '031: Coupling of the software systems'
description: 'In this post we will see about - 031: Coupling of the software systems'
categories:
  - Message Broker
  - RabbitMQ
tags:
  - reference
  - value
companies: []
date: 2025-09-18 09:00:00
lastmod: 2025-09-18 09:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

- Coupling is the **dependency between two modules**.
- Dependency injection reduces code-level coupling.
- Message brokers reduce architectural coupling.

```mermaid
flowchart   
    subgraph wcf["Coupling of messaging modules"]
    
   

    A --> D
    D --> B
    B --> C
    B --> A
    C --> D
    C --> A
    C --> B
    

    
end
```

- A message broker solves tight coupling between communicating modules.
- It acts as an intermediary, managing messaging between modules.
- Modules only send messages to the broker; they do not manage the receiver directly.
- The broker routes messages to the correct module and converts them to the required format.

- A message broker is middleware that reduces coupling by introducing an intermediate messaging layer.

```mermaid
flowchart   
    subgraph wcf["Coupling of messaging modules"]
    
    direction TB

    A[Module A] <--> MB[Message Broker]
    B[Module B] <--> MB
    C[Module C] <--> MB
    D[Module D] <--> MB
    
    
end
```

