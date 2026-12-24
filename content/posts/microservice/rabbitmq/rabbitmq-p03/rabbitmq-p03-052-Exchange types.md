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
date: 2025-12-03 12:00:00
lastmod: 2025-12-03 12:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

An exchange is a message-routing agent in a virtual host. It receives messages and routes them to zero or more queues.

AMQP provides four default exchange types:

1. Direct – `amq.direct`
2. Fanout – `amq.fanout`
2. Topic – `amq.topic`
2. Headers – `amq.match`

Custom exchange types are also possible.


## Flow of direct exchange type – amq.direct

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

1. Queue binds to exchange with routing key K.
2. Publisher sends a message with routing key R.
3. Message routes to the queue when K equals R.


```mermaid
flowchart LR
    subgraph wcf["Direct Exchange Routing"
]

    subgraph applayer[
]
        exc[Exchange]
    end

    subgraph systemLayer[
]
        AQ1[Queue1]
        AQ2[Queue2]
        AQ3[Queue3]
        AQ4[Queue4]
    end

    exc --> AQ1
    exc --> AQ2
    exc --> AQ3
    exc --> AQ4
end
```

## The fan-out exchange type – amq.fanout

Queues bind without arguments. All bound queues receive every published message.

```mermaid
flowchart LR
    subgraph wcf["Fanout Exchange Routing"
]

    subgraph applayer[
]
        exc[News]
    end

    subgraph systemLayer[
]
        AQ1[Sports]
        AQ2[Technology]
        AQ3[Breaking]
        AQ4[Business]
    end

    exc --news.sports--> AQ1
    exc --news.technology--> AQ2
    exc --news.breaking--> AQ3
    exc --news.business--> AQ4
end
```

## The topic exchange type – amq.topic

A queue binds to the exchange using a routing pattern, `P`. The publisher sends a message with routing key `R`; the queue receives it when `R` matches `P`.

The routing key contains dot-separated words, such as `news.tech`. In the pattern, `*` matches one word and `#` matches zero or more words. For example, `news.*` matches `news.tech`.



## The headers exchange type – amq.match

Headers exchanges route messages by matching message headers, ignoring the routing key. The binding headers use the `x-match` argument to require all or any headers to match.

```mermaid
flowchart LR
    subgraph wcf["Topic Exchange Routing"
]

    subgraph applayer[
]
        exc[Exchange]
    end

    subgraph systemLayer[
]
        AQ1[Sports]
        AQ2[Technology]
        AQ3[Breaking]
        AQ4[Business]
    end

    exc --news.*--> AQ1
    exc --logs.*--> AQ2
    exc --stats.*--> AQ3
    exc --tasks.*--> AQ4
end
```