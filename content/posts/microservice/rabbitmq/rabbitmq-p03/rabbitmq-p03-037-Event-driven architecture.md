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
date: 2025-10-10 03:00:00
lastmod: 2025-10-10 03:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

EDA uses push-based communication, allowing producers to send messages to consumers
that react through listeners.

EDA consists of four elements:

1. **Event creator:** Produces events.
2. **Event consumer:** Receives and reacts to events.
3. **Event manager:** Routes events between creators and consumers.
4. **Event:** An action detected by an event consumer.


{{<figure
src="/img/rabbitmq/image.png"
alt="EDA consists of four elements"
title="EDA consists of four elements"
caption="EDA consists of four elements" >}}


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

