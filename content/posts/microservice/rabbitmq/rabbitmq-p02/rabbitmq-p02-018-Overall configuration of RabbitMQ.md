---
url: "rabbitmq-p02-018"
title: "RabbitMQ"
subtitle: "018: Overall configuration of RabbitMQ"
date: "2026-12-12 00:59:08"
description: ""
chapters:
  - "02 Configuring RabbitMQ"
categories:
  - "Dot Net"
tags:
  - "reference"
  - "value"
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