---
url: rabbitmq-p02-018
title: RabbitMQ
chapters:
  - 02 Configuring RabbitMQ
subtitle: '018: Overall configuration of RabbitMQ'
description: 'In this post we will see about - 018: Overall configuration of RabbitMQ'
categories:
  - Message Broker
  - RabbitMQ
tags:
  - reference
  - value
companies: []
date: 2025-08-02 06:00:00
lastmod: 2025-08-02 06:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

* Environment variables: These are specified in the networking parameters and file locations
* Configuration file: This expresses the server component settings for permissions, limits, plugins, and clusters
* Runtime parameters: These define the cluster settings that would change at run time

### In Unix-based systems

You can find the configuration file in the following folder: 

/etc/rabbitmq/rabbitmq.config

### In Windows

You can find the configuration file in the following folder: 

C:\Program Files (x86)\RabbitMQ_Server\etc\rabbitmq.config

### In Docker 

```plain
docker exec -it rabbitmq ls -la /etc/rabbitmq/
```


{{<figure
src="/img/rabbitmq/docker-config-file.png"
alt="docker-config-file"
title="docker-config-file"
caption="docker-config-file" >}}