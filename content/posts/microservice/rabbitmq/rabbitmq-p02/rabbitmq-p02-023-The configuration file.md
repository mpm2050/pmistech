---
url: rabbitmq-p02-023
title: RabbitMQ
chapters:
  - 02 Configuring RabbitMQ
subtitle: '023: The configuration file'
description: 'In this post we will see about - 023: The configuration file'
categories:
  - Message Broker
  - RabbitMQ
tags:
  - reference
  - value
companies: []
date: 2025-08-20 09:00:00
lastmod: 2025-08-20 09:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

## Configuration file

RabbitMQ configuration is commonly stored in `rabbitmq.conf`. It uses key-value settings:

```ini
default_user = guest
default_pass = guest
listeners.tcp.default = 5672
management.tcp.port = 15672
```

The configuration file location depends on the operating system and installation method. View the effective configuration with:

```bash
rabbitmq-diagnostics environment
```

Restart RabbitMQ after changing the configuration:

```bash
rabbitmqctl stop_app
rabbitmqctl start_app
```

