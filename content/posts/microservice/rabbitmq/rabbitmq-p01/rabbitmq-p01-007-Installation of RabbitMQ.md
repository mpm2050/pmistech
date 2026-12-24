---
url: rabbitmq-p01-007
title: RabbitMQ
chapters:
  - 01 Getting Started
subtitle: '007: Installation of RabbitMQ'
description: 'In this post we will see about - 007: Installation of RabbitMQ'
categories:
  - Message Broker
  - RabbitMQ
tags:
  - reference
  - value
companies: []
date: 2025-06-23 09:00:00
lastmod: 2025-06-23 09:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---


## On Docker

Here RabbitMQ installed at Docker then it runs 

```plain
docker run -d 
--name rabbitmq 
-p 5672:5672 
-p 15672:15672 
rabbitmq:4-management
```


 once you run this command it will create image if image already exists else it pull repo from info then it runs rabbit MQ

 once run the rabbitMq is available at the url http://localhost:15672/

 {{<figure
    src="/img/rabbitmq/run-on-browser-rabbitmq.png"
    alt="Browser view of RabbitMQ"
    title="Browser view of RabbitMQ"
    caption="Browser view of RabbitMQ"
>}}