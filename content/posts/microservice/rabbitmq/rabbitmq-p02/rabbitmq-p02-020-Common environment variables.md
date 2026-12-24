---
url: rabbitmq-p02-020
title: RabbitMQ
chapters:
  - 02 Configuring RabbitMQ
subtitle: '020: Common environment variables'
description: 'In this post we will see about - 020: Common environment variables'
categories:
  - Message Broker
  - RabbitMQ
tags:
  - reference
  - value
companies: []
date: 2025-08-09 12:00:00
lastmod: 2025-08-09 12:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

* RABBITMQ_BASE: This variable basically locates the directory of RabbitMQ. This directory has the database and log files.
* RABBITMQ_CONFIG_FILE: Although the configuration file of RabbitMQ has a default location, you can change its location using this environment variable.
* RABBITMQ_LOGS: RabbitMQ supports different levels of logs. Whenever RabbitMQ is creating a log file,  it has a default location; however, you can change its location using this environment variable.
* RABBITMQ_NODE_IP_ADDRESS: RabbitMQ binds to all network interfaces as a default property. As RabbitMQ gives us a full control over network interfaces, we can easily change its binding network using this variable, such as 127.0.0.1.
* RABBITMQ_NODE_PORT: RabbitMQ has a default port, 5672; however, we have sometimes collision on ports, so we should change the ports that RabbitMQ binds. We can change RabbitMQ's binding port using this variable.
* RABBITMQ_PLUGINS_DIR: RabbitMQ has many very useful plugins that will be enabled through RabbitMQ. RabbitMQ has a default location for these Erlang coded plugins; however, you can change its location.

