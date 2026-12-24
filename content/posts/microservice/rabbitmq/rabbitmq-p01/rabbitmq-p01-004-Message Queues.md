---
url: rabbitmq-p01-004
title: RabbitMQ
chapters:
  - 01 Getting Started
subtitle: '004: Message Queues'
description: 'In this post we will see about - 004: Message Queues'
categories:
  - Message Broker
  - RabbitMQ
tags:
  - reference
  - value
companies: []
date: 2025-06-12 12:00:00
lastmod: 2025-06-12 12:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

```mermaid
flowchart LR  
    subgraph wcf["Message Queue"]
    
    subgraph applayer["Application Layer"]
        APP1[Application 1]
        APP2[Application 2] 
        APPn[Application n]        
    end

    subgraph systemLayer["Message Queue System"]
        AQ1[Queue1]
        AQ2[Queue2]
        AQn[Queuen]
    end

    subgraph systemLayer2["Queue System"]
        CA1[Consumer Application 1]
        CA2[Consumer Application 2]
        CAn[Consumer Application n]
    end

    APP1 --> systemLayer
    APP2 --> systemLayer
    APPn --> systemLayer
    AQ1 --> AQ2
    AQ2 --> AQn

    systemLayer --> CA1
    systemLayer --> CA2
    systemLayer --> CAn

    
end
```