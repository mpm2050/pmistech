---
url: rabbitmq-p03-050
title: RabbitMQ
chapters:
  - 03 Architecture and Messaging
subtitle: '050: AMQP messages'
description: 'In this post we will see about - 050: AMQP messages'
categories:
  - Message Broker
  - RabbitMQ
tags:
  - reference
  - value
companies: []
date: 2025-11-26 06:00:00
lastmod: 2025-11-26 06:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---


A message contains:
* Binary content
* Headers
* Properties

```mermaid
classDiagram
     
      class Duck{
          Header
          Properties
          byte[]:Content
      }
```