---
url: rabbitmq-p03-037
title: RabbitMQ
chapters:
  - 03 Architecture and Messaging
subtitle: '037: Event-driven architecture'
description: 'In this post we will see about - 037: Event-driven architecture'
categories:
  - Message Broker
  - RabbitMQ
tags:
  - reference
  - value
companies: []
date: 2025-11-15 09:00:00
lastmod: 2025-11-15 09:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
---

producers send message to the
consumers. Before EDA, consumers always await their incoming messages from
producers. Then, one of the processes had to control the waiting process. With EDA,
we have listeners, whose duty is to trigger the listener event whenever a message is
received.

EDA is a push-based communication
between producer and consumer, which gives reaction to the events.

The structure of EDA consists of four elements: 

1. event creator or producer, 
2. event consumer, 
3. event manager, 
4. and event.


* Event creator is just the source of event
* Event consumer is a listener of event that needs to know the event has
occurred
* Event manager is a middleware between creator and consumer, which is the
controller of the events and triggers the related event consumers
* Event is an action that is detected by a Event listener or consumer.


![](/img/rabbitmq/image.png)


```mermaid
flowchart LR
    subgraph wcf["Event Driven Architecture"
]

    subgraph applayer[
]
        nh[News Handler]
        sf[Stock Feed]
        th[Ticket Handler]
        dbi[Database Interaction]
        wi[Web Interaction]
        ws[Web Service]
    end

    subgraph systemLayer[
]
        esb[ESB]
    end

    subgraph systemLayer2[
]
        nhl[News Listener]
        sfl[Stock Listener]
        thl[Ticket Listener]
        dbli[Database Listener]
        wil[Web Listener]
        wsl[Web Listener]
    end

   nh --> esb --> nhl
   sf --> esb --> sfl
   th --> esb --> thl
   dbi --> esb --> dbli
   wi --> esb --> wil
   ws --> esb --> wsl
   
   
   

end
```

