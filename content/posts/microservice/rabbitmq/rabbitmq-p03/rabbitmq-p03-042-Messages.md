---
url: rabbitmq-p03-042
title: RabbitMQ
chapters:
  - 03 Architecture and Messaging
subtitle: '042: Messages'
description: 'In this post we will see about - 042: Messages'
categories:
  - Message Broker
  - RabbitMQ
tags:
  - reference
  - value
companies: []
date: 2025-12-03 12:00:00
lastmod: 2025-12-03 12:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
---


Messages are the main entity in the messaging systems. Producers can send
messages, Message Brokers then process the messages and route the messages
through queues, and lastly, consumers listen to the messages. So, every other concept
in messaging operates with messages.

Messages have some information in them. Messages have 

- headers, which have information about the sender, receiver, and message format. Moreover, messages
have 
- bodies, which have the exact information that producers send to the consumers.
Message bodies could be in 
- different types of formats such as XML, JSON, binary data, and so on.