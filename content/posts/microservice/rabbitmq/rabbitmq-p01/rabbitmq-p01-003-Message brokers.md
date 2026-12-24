---
url: rabbitmq-p01-003
title: RabbitMQ
chapters:
  - 01 Getting Started
subtitle: '003: Message brokers'
description: 'In this post we will see about - 003: Message brokers'
categories:
  - Message Broker
  - RabbitMQ
tags:
  - reference
  - value
companies: []
date: 2025-06-08 21:00:00
lastmod: 2025-06-08 21:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---


- A Message Broker is an architectural pattern that can receive messages from multiple destinations, determine the correct destination, and route the message along the correct route, as stated in the book Enterprise Integration Patterns by Hohpe and Woolf. 
- Message brokers enable systems to deal with messaging and routing by  mediating communication among components. 
- Once applications implement a message broker pattern, it decreases the coupling between application components.

```mermaid
flowchart LR  
    subgraph wcf["Message Broker"]
    
    subgraph applayer["Application Layer"]
        APP1[Application 1]
        APP2[Application 2] 
        APPn[Application n]        
    end

    subgraph systemLayer["Our System"]
        A[Message Broker]
        B[Application 1]
        sv[Application  2]
        pb[Application n]
    end

    APP1 --> A
    APP2 --> A
    APPn --> A
    A --> B
    A --> sv
    A --> pb    
end
```

Message Brokers address the following concerns in the communication layer:

* Transforming messages to alternative formats
* Routing messages to destinations
* Supporting different types of patterns to send messages
* Receiving and responding to events
* Performing message aggregation
* Persisting the message states
* Ensuring the receiving and sending of message
* Decoupling the destination software systems