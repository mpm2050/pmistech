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
date: 2025-11-19 00:00:00
lastmod: 2025-11-19 00:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
---

Now, we are ready to dive into the concepts of the messaging.
The following screenshot describes the overall picture of messaging concepts. We
have 

1. Producers, who are responsible for creation of messages; 
2. Message Brokers, who are responsible for ensuring the message sending from Producer to Consumer;
3. Consumers, who are responsible for receiving the messages; and messages, who are the entity that will be sent and received.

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