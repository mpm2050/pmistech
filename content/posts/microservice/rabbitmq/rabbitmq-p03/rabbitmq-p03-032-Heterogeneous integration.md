---
url: rabbitmq-p03-032
title: RabbitMQ
chapters:
  - 03 Architecture and Messaging
subtitle: '032: Heterogeneous integration'
description: 'In this post we will see about - 032: Heterogeneous integration'
categories:
  - Message Broker
  - RabbitMQ
tags:
  - reference
  - value
companies: []
date: 2025-10-28 06:00:00
lastmod: 2025-10-28 06:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
---

Nowadays, every software systems are using different types of technologies, such as
Java Platform, .Net Framework, Mainframes, and so on. Also, the mobility and web
gives us the opportunity to add new clients to our software systems. Therefore, we
have to merge these technology stacks in software architecture and connect them to
each other; for instance, connecting Java Platform to .Net Framework. Then, we have
another problem in our software system: Heterogeneous Integration.


```mermaid
flowchart   
    subgraph wcf["Heterogeneous Integration"]
    
    direction LR

    A[.Net] <--> MB[Message Broker]
    B[JAVA] <--> MB
    C[Python] <--> MB
    D[C/C++] <--> MB
    
    
end
```