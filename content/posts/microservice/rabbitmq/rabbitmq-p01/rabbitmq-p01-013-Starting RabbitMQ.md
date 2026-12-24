---
url: rabbitmq-p01-013
title: RabbitMQ
chapters:
  - 01 Getting Started
subtitle: '013: Starting RabbitMQ in Docker'
description: 'In this post we will see about - 013: Starting RabbitMQ'
categories:
  - Message Broker
  - RabbitMQ
tags:
  - rabbitmqctl
  - docker
  - status
companies: []
date: 2025-07-15 03:00:00
lastmod: 2025-07-15 03:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---


Checking status of rabbitMQ

```plain
docker exec 
-it rabbitmq 
rabbitmqctl status
```