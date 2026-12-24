---
url: rabbitmq-p04-055
title: RabbitMQ
chapters:
  - 04 Clustering and High Availability
subtitle: '055: High reliability in RabbitMQ'
description: 'In this post we will see about - 055: High reliability in RabbitMQ'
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
draft: true
---

High reliability in RabbitMQ

Running RabbitMQ on a single server creates reliability and scalability risks. 

Two distribution options are federation and clustering. 

1. Federation transfers messages between brokers and requires the RabbitMQ federation plugin. 
2. Clustering coordinates multiple RabbitMQ nodes and is supported natively.

Before exploring federation, consider Shovel. Shovel provides client-like connections that read messages from a source and write them to a destination. It also handles connection failures and requires a plugin:


```mermaid
flowchart 
    subgraph wcf["Distribution in RabbitMQ"]

        APP1[Federation / Shovel]
        APP2[Cluster]
    end

```

in Next post we will deals about "Federation in RabbitMQ"