---
url: rabbitmq-p03-046
title: RabbitMQ
chapters:
  - 03 Architecture and Messaging
subtitle: '046: Exchanges in AMQ'
description: 'In this post we will see about - 046: Exchanges in AMQ'
categories:
  - Message Broker
  - RabbitMQ
tags:
  - reference
  - value
companies: []
date: 2025-11-11 18:00:00
lastmod: 2025-11-11 18:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

- Exchanges generally take message
- Route messsage to zero or more message queues


```mermaid
classDiagram

      class Exchanges{
          Name
          Durable
          Auto-delete
      }
```

Exchanges have these properties:

* Name: Automatically assigned by the server
* Durable: Remains or disappears with the server
* Auto-delete: Deleted when the last queue is removed