---
url: "rabbitmq-p03-032"
title: "RabbitMQ"
subtitle: "032: Heterogeneous integration"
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