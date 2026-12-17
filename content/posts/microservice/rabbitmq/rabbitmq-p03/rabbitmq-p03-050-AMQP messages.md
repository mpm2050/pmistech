---
url: rabbitmq-p03-050
title: RabbitMQ
chapters:
  - 03 Architecture and Messaging
subtitle: '050: AMQP messages'
description: 'இங்கு நாம் 050: AMQP messages பற்றி அறிவோம்'
categories:
  - Message Broker
  - RabbitMQ
tags:
  - reference
  - value
date: 2026-12-12 00:59:09
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
---


A Message consists of these following attributes:
* Content that is a binary data
* Header
* Properties

```mermaid
classDiagram
     
      class Duck{
          Header
          Properties
          byte[]:Content
      }
```