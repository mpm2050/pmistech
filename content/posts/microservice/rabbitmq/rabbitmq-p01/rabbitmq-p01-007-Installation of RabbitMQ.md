---
url: "rabbitmq-p01-007"
title: "RabbitMQ"
subtitle: "007: Installation of RabbitMQ"
date: "2026-12-12 00:59:08"
description: ""
chapters:
  - "01 Getting Started"
categories:
  - "Dot Net"
tags:
  - "reference"
  - "value"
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