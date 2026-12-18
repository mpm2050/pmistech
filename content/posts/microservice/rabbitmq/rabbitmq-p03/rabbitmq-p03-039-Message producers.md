---
url: rabbitmq-p03-039
title: RabbitMQ
chapters:
  - 03 Architecture and Messaging
subtitle: '039: Message producers'
description: 'In this post we will see about - 039: Message producers'
categories:
  - Message Broker
  - RabbitMQ
tags:
  - reference
  - value
companies: []
date: 2025-11-22 15:00:00
lastmod: 2025-11-22 15:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
---


* A producer doesn't have a limit for messages, so it can send a large number of
messages. Moreover, it clarifies the receiver. 
* However, routing to the right receiver is not the producer's duty. 
* Finally, one of the duties of the producer is to specify the Message Broker's network address such as IP address and its port address.
* Consequently, Producer has the least duty in the messaging concepts. It has mainly one duty that is sending the message.