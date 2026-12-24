---
url: rabbitmq-p03-047
title: RabbitMQ
chapters:
  - 03 Architecture and Messaging
subtitle: '047: Message queues'
description: 'In this post we will see about - 047: Message queues'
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
draft: true
---

## First-In-First-Out (FIFO)

Messages are stored in First-In-First-Out (FIFO) order.

## Weak FIFO

When multiple consumers read a queue, one may receive messages before another. Therefore, AMQP queues are weak FIFO.

```mermaid
classDiagram

      class Exchanges{
          Name
          Durable
          Exclusive
          Auto-delete
      }
```

Message Queue properties:
* Name: Queue name
* Durable: Prevents message loss
* Exclusive: Deleted when the connection closes
* Auto-delete: Deleted after the last consumer unsubscribes