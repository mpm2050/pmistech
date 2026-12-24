---
url: rabbitmq-p03-038
title: RabbitMQ
chapters:
  - 03 Architecture and Messaging
subtitle: '038: Messaging concepts'
description: 'In this post we will see about - 038: Messaging concepts'
categories:
  - Message Broker
  - RabbitMQ
tags:
  - reference
  - value
companies: []
date: 2025-10-13 18:00:00
lastmod: 2025-10-13 18:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

The following diagram shows the key messaging concepts:

1. **Producer:** Creates messages.
2. **Message broker:** Routes messages from the producer to the consumer.
3. **Consumer:** Receives messages.
4. **Message:** The data sent between the producer and consumer.

```mermaid
flowchart   
    subgraph wcf["Producer, Message Broker and Consumer"]
    
            P[Producer]
            MB[Message Broker] 
            C[Consumer] 
        
    direction LR
        P <--> MB <--> C

        
    end
```