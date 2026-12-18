---
url: rabbitmq-p03-052
title: RabbitMQ
chapters:
  - 03 Architecture and Messaging
subtitle: '052: Exchange types'
description: 'In this post we will see about - 052: Exchange types'
categories:
  - Message Broker
  - RabbitMQ
tags:
  - reference
  - value
companies: []
date: 2026-01-08 18:00:00
lastmod: 2026-01-08 18:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
---

Exchanges is a message routing agent within a
Virtual Host. Exchanges receive the messages and route to the zero or more Message
Queues.

We have five exchanges types
in AMQP. Note that these are the types by default, but you can extend AMQP and
create your own type of exchange. Exchange Types with their functionalities are
listed as follows.



1. Exchange types
  1. The direct exchange type – amq.direct
  1. The fan-out exchange type – amq.fanout
  1. The topic exchange type – amq.topic
  1. The headers exchange type – amq.match

  ```mermaid
sequenceDiagram

    participant MQ as Message Queue
    participant EX as Exchange
    participant PUB as Publisher
    participant MSG as Message

    
    
    MQ->>EX: binds using a routing key, K    
    
    PUB->>EX: sends the Exchange a message routing key, R.
    alt if K equals to R
    MSG-->>MQ: Pass    
    end
```
## Flow of direct exchange type – amq.direct

1. A message queue binds to the exchange using a routing key, K.
2. Then, a publisher sends the Exchange a message with the routing key, R.
3. The message is passed to the message queue if K equals to R.