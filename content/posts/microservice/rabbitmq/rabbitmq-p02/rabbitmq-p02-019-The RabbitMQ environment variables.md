---
url: rabbitmq-p02-019
title: RabbitMQ
chapters:
  - 02 Configuring RabbitMQ
subtitle: '019: The RabbitMQ environment variables'
description: 'In this post we will see about - 019: The RabbitMQ environment variables'
categories:
  - Message Broker
  - RabbitMQ
tags:
  - reference
  - value
companies: []
date: 2025-08-05 21:00:00
lastmod: 2025-08-05 21:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

# RabbitMQ Environment Variables

RabbitMQ uses environment variables to configure paths, networking, Erlang options, and runtime behavior.

## Common Variables

- `RABBITMQ_CONFIG_FILE`: Main configuration file.
- `RABBITMQ_NODENAME`: RabbitMQ node name.
- `RABBITMQ_NODE_PORT`: AMQP port.
- `RABBITMQ_DIST_PORT`: Inter-node communication port.
- `RABBITMQ_MNESIA_BASE`: Data directory.
- `RABBITMQ_LOG_BASE`: Log directory.
- `RABBITMQ_ADVANCED_CONFIG_FILE`: Advanced configuration file.
- `RABBITMQ_ERLANG_COOKIE`: Cluster authentication cookie.
- `RABBITMQ_SERVER_ADDITIONAL_ERL_ARGS`: Extra Erlang VM arguments.

## Example

```bash
export RABBITMQ_NODENAME=rabbit@localhost
export RABBITMQ_NODE_PORT=5672
export RABBITMQ_MNESIA_BASE=/var/lib/rabbitmq/mnesia
```

## Note

Restart RabbitMQ after changing environment variables. Keep the Erlang cookie secure.

