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
date: 2025-12-14 09:00:00
lastmod: 2025-12-14 09:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
---

1. Message: This is produced by the Publisher application using AMQP Client
with placing related information such as Content, Properties, and Routing
Information to the Message.
2. Exchange: This receives the Message, which is sent from the Producer, then
routes message to the right Queues, which is set on the message's Routing
Information. Message will be sent to multiple queues, since it is determined
with the Bindings.
3. Message Queue: This receives the Message and adds it to their waiting list.
As soon as possible, Message Queue sends message to the related consumer.
If Message Queue cannot send the Message, it stores the Message in a disk or
memory.
4. Consumer: This receives the Message and sends Acknowledgement Message
(usually it is sent automatically) to the Publisher.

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