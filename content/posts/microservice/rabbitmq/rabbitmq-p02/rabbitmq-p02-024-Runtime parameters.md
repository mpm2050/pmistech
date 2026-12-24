---
url: rabbitmq-p02-024
title: RabbitMQ
chapters:
  - 02 Configuring RabbitMQ
subtitle: '024: Runtime parameters'
description: 'In this post we will see about - 024: Runtime parameters'
categories:
  - Message Broker
  - RabbitMQ
tags:
  - reference
  - value
companies: []
date: 2025-08-24 00:00:00
lastmod: 2025-08-24 00:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

## Runtime parameters

RabbitMQ runtime parameters are configuration values stored in the database instead of `rabbitmq.conf`.

Use them to configure virtual hosts, exchanges, queues, plugins, federation and shovel connections, and policies. Changes take effect immediately and do not require a RabbitMQ restart.

## Manage parameters

List parameters:

```bash
rabbitmqctl list_parameters
```

Set a parameter:

```bash
rabbitmqctl set_parameter component_name key_name value
```

Clear a parameter:

```bash
rabbitmqctl clear_parameter component_name key_name
```

For a virtual host:

```bash
rabbitmqctl list_parameters --vhost <vhost>
rabbitmqctl set_parameter --vhost <vhost> component_name key_name value
rabbitmqctl clear_parameter --vhost <vhost> component_name key_name
```

## Policies

Policies are runtime parameters that control queue and exchange behavior across matching resources.

```bash
rabbitmqctl set_policy --vhost <vhost> <policy-name> '<pattern>' '{"max-length":10000,"overflow":"reject-publish"}' --apply-to queues
```

List or remove policies:

```bash
rabbitmqctl list_policies --vhost <vhost>
rabbitmqctl clear_policy --vhost <vhost> <policy-name>
```

