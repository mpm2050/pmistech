---
url: rabbitmq-p03-043
title: RabbitMQ
chapters:
  - 03 Architecture and Messaging
subtitle: '043: Advanced Message Queuing Protocol (AMQP)'
description: 'இங்கு நாம் 043: Advanced Message Queuing Protocol (AMQP) பற்றி அறிவோம்'
categories:
  - Message Broker
  - RabbitMQ
tags:
  - reference
  - value
date: 2026-12-12 00:59:08
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
---

AMQ stands for Advanced Message Queuing,

## AMQ four model elements:

1.  Message Flow: It explains the message life cycle
2.  Exchanges: It accepts messages from publisher, and then routes to the Message Queues
3.  Message Queues: It stores messages in memory or disk and delivers messages to the consumers
4. Bindings: It specifies the relationship between an exchange and a message queue that tells how to route messages to the right Message Queues