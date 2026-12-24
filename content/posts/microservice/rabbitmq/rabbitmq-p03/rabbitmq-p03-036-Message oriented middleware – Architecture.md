---
url: rabbitmq-p03-036
title: RabbitMQ
chapters:
  - 03 Architecture and Messaging
subtitle: '036: Message oriented middleware – Architecture'
description: 'In this post we will see about - 036: Message oriented middleware – Architecture'
categories:
  - Message Broker
  - RabbitMQ
tags:
  - reference
  - value
companies: []
date: 2025-10-06 12:00:00
lastmod: 2025-10-06 12:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

Message-oriented middleware enables software components on the same or different
networks to communicate. In a producer/consumer pattern, it receives messages
from producers and routes them to the appropriate consumers.



```mermaid
flowchart   
    subgraph wcf["Message Oriented Middleware architecture"]
    
    subgraph producerLayer["Producer"]
        P[Producer] 
    end
    subgraph mesQLayer["Message Oriented Middleware"]
        R[Route]
        Q1[Q1] 
        Q2[Q2] 
    end
    subgraph consumerLayer["Consumers Layer"]
        Q1 <--> C1[Consumer1]
        Q2 <--> C2[Consumer2]
    end

    P --> R
    R --> Q1
    R --> Q2

    producerLayer -.Send Message to Consumers.-> consumerLayer
    
end
```