---
url: "rabbitmq-p03-033"
title: "RabbitMQ"
subtitle: "033: Addressing scalability"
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

In dictionary definition, Scalability simply means that the software or network
system can adapt to increased demands. Scalability is our modern software
engineering problem; lots of academic papers have aimed to solve this well-known
issue.


Message Brokers gives us these items in its muscle:

* It increases the overall throughput of the system, which reduces the response time of the software system
* Multiple message receiver and sender capability of Message Broker gives us an opportunity to cope with concurrent messages
* It allows us to create an Asynchronous System, so we have an opportunity to control messaging in our modules in an event-driven manner