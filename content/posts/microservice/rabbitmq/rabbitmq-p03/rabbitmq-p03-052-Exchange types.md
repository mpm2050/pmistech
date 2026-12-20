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

1. A message queue binds to the exchange using a routing key, K.
2. Then, a publisher sends the Exchange a message with the routing key, R.
3. The message is passed to the message queue if K equals to R.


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

1. A message queue binds to the exchange with no arguments.
2. Whenever a publisher sends the Exchange a message, the message is passed to the message queues unconditionally:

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

The flow of direct exchange type (as shown in the previous screenshot) is as follows:

1. A message queue binds to the Exchange using a routing pattern, P.
2. A publisher sends the exchange a message with the routing key, R.
3. The message is passed to the message queue if R matches P.
4. Matching algorithm works as follows: The routing key used for a topic

exchange must consist of zero or more words delimited by dots such as
"news.tech". The routing pattern works like a regular expression such as
"*" matches single word and # matches zero or more words. For instance,
"news.*" matches the "news.tech".



## The headers exchange type – amq.match

Headers Exchange Type is the most powerful exchange type in AMQP. Headers
exchange route messages based on the matching message headers. Exchange ignores
the routing key. Whenever creating the exchanges, we specify the related headers
on the exchanges, so message's headers are matched with the exchange headers
using "x-match" argument. We will be looking at this Exchange Type in the Client
Chapters.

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