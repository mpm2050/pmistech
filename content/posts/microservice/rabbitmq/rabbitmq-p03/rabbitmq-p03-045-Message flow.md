---
url: rabbitmq-p03-045
title: RabbitMQ
chapters:
  - 03 Architecture and Messaging
subtitle: '045: Message flow'
description: 'In this post we will see about - 045: Message flow'
categories:
  - Message Broker
  - RabbitMQ
tags:
  - reference
  - value
companies: []
date: 2025-11-08 03:00:00
lastmod: 2025-11-08 03:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

1. **Message:** Created by the Publisher using an AMQP client, containing content, properties, and routing information.
2. **Exchange:** Receives the Message from the Producer and routes it to queues based on routing information and bindings.
3. **Message Queue:** Stores the Message and delivers it to a Consumer. It persists the Message if delivery is not possible.
4. **Consumer:** Receives the Message and sends an acknowledgement (usually automatically).

```mermaid
flowchart
    subgraph wcf["Message Flow"]


    
        pub["Publisher"]
    

    subgraph systemLayer2[" "]
        msgq1[Message Queue 1]
        msgq2[Message Queue 2]
        msgq3[Message Queue n]
    end

    pub --> Message --> exch[Exchange]
    exch --> msgq1
    exch --> msgq2
    exch --> msgq3
    
    
    
    

    
    
    

end
```