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
date: 2025-12-18 00:00:00
lastmod: 2025-12-18 00:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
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

Exchanges are declared with following important properties:

* Name: Usually, server gives its name automatically
* Durable: Message Queue remains present or not, depending on whether durable is set or transient is set
* Auto-delete: When all queues finish, exchanges are deleted automatically