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
date: 2025-12-21 15:00:00
lastmod: 2025-12-21 15:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
---

## First-In-First-Out (FIFO)

They store the messages in a First-In-First-Out (FIFO) way that is well
defined in the queue data structure.

## weak-FIFO

Different from Queue data structure, if multiple
readers from a queue is active, then one of the reader sometimes has a priority over
another. Then, prior one takes the message before the other readers. Therefore,
message queue in AMQ model is called as weak-FIFO.

```mermaid
classDiagram

      class Exchanges{
          Name
          Durable
          Exclusive
          Auto-delete
      }
```

Message Queues have the properties like Exchanges. The most important ones are
listed as follows:
* Name: Defines the name of Message Queue
* Durable: If set, the Message Queue can't lose any message
* Exclusive: If set, the Message Queue will be deleted after connection is closed
* Auto-delete: If set, the Message Queue is deleted after last consumer has unsubscribed