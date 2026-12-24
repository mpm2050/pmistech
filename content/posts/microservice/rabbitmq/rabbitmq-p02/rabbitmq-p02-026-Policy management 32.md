---
url: rabbitmq-p02-026
title: RabbitMQ
chapters:
  - 02 Configuring RabbitMQ
subtitle: '026: Policy management'
description: 'In this post we will see about - 026: Policy management'
categories:
  - Message Broker
  - RabbitMQ
tags:
  - reference
  - value
companies: []
date: 2025-08-31 06:00:00
lastmod: 2025-08-31 06:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

# Policy Management

RabbitMQ policies apply configuration to matching queues or exchanges.

## Create a Policy

```bash
rabbitmqctl set_policy <name> "<pattern>" <definition> --apply-to <type>
```

Example:

```bash
rabbitmqctl set_policy ha-queue "^ha\." '{"ha-mode":"all"}' --apply-to queues
```

This applies `ha-mode=all` to queues whose names start with `ha.`.

## Common Settings

- `max-length`: Maximum number of messages
- `max-length-bytes`: Maximum queue size
- `message-ttl`: Message lifetime in milliseconds
- `queue-mode: lazy`: Move messages to disk
- `ha-mode: all`: Replicate a queue across nodes

## Manage Policies

```bash
# List policies
rabbitmqctl list_policies

# Delete a policy
rabbitmqctl clear_policy <name>
```

Patterns use regular expressions. When several policies match, the longest pattern takes priority.

