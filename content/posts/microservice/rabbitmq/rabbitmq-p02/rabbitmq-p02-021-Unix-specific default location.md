---
url: rabbitmq-p02-021
title: RabbitMQ
chapters:
  - 02 Configuring RabbitMQ
subtitle: '021: Unix-specific default location'
description: 'In this post we will see about - 021: Unix-specific default location'
categories:
  - Message Broker
  - RabbitMQ
tags:
  - reference
  - value
companies: []
date: 2025-08-13 03:00:00
lastmod: 2025-08-13 03:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

# Unix-specific default locations

On Unix-like systems, RabbitMQ uses standard system directories for configuration, data, logs, and runtime files.

| Purpose | Default location |
|---|---|
| Configuration directory | `/etc/rabbitmq` |
| Main configuration file | `/etc/rabbitmq/rabbitmq.conf` |
| Advanced configuration file | `/etc/rabbitmq/advanced.config` |
| Environment configuration | `/etc/rabbitmq/rabbitmq-env.conf` |
| Data and Mnesia directory | `/var/lib/rabbitmq/mnesia` |
| Log directory | `/var/log/rabbitmq` |
| Enabled plugins file | `/etc/rabbitmq/enabled_plugins` |

## Configuration files

- `rabbitmq.conf` uses the RabbitMQ configuration syntax.
- `advanced.config` uses Erlang terms for settings that require the advanced format.
- `rabbitmq-env.conf` defines environment variables for RabbitMQ and its Erlang runtime.

Example environment configuration:

```ini
# /etc/rabbitmq/rabbitmq-env.conf
RABBITMQ_NODENAME=rabbit@server
RABBITMQ_NODE_PORT=5672
RABBITMQ_LOG_BASE=/var/log/rabbitmq
```

## Verifying effective locations

Run this command on the RabbitMQ host to print the node environment and configured directories:

```shell
sudo rabbitmq-diagnostics environment
```

Package installations also create a `rabbitmq` operating-system user. The RabbitMQ service should have the necessary read and write access to its data and log directories.

> **Note:** Installation method, Linux distribution, container settings, and environment overrides can change these locations. Use `rabbitmq-diagnostics environment` to confirm the values used by the running node.

