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
date: 2025-10-24 15:00:00
lastmod: 2025-10-24 15:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
---

- Problem Coupling is generally referred to as the expression of **dependency between two modules** with respect to each other


* Code level coupling can be solved with dependency injection. 
* Architectural coupling can be solved with message brokers.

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

- Message Broker is an awesome solution for the well-known problem of high-coupled software systems that is communicated between modules
- Message Broker creates an abstraction between modules, so that messaging functionality is controlled and managed by the Message Broker itself.
- Modules are not aware of the sending or receiving of messages; they only send their messages to the right receiver via Message Broker. 
- Message Broker routes these messages to the right module and transforms them to the appropriate messaging format.


- Message Broker is defined as messaging middleware that simply makes a transition of high-coupled messaging modules to the low-coupled messaging modules by creating the intermediate layer between modules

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

