---
url: "rabbitmq-p03-042"
title: "RabbitMQ"
subtitle: "042: Messages"
date: "2026-12-12 00:59:08"
description: ""
chapters:
  - "Architecture and Messaging"
categories:
  - "Dot Net"
tags:
  - "reference"
  - "value"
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