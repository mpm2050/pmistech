---
url: rabbitmq-p02-025
title: RabbitMQ
chapters:
  - 02 Configuring RabbitMQ
subtitle: '025: Parameter management'
description: 'In this post we will see about - 025: Parameter management'
categories:
  - Message Broker
  - RabbitMQ
tags:
  - reference
  - value
companies: []
date: 2025-08-27 15:00:00
lastmod: 2025-08-27 15:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

## Overview

RabbitMQ parameters let you configure some broker features at runtime, without changing the server configuration file. Parameters are stored by RabbitMQ and can be applied as virtual-host-specific or cluster-wide settings.

There are two related concepts:

- **Parameters** — runtime configuration values for a component or feature.
- **Policies** — named parameter sets that RabbitMQ applies to matching queues or exchanges.

Parameters are commonly used for federation and shovels. Policies are commonly used to configure queue mirroring or quorum settings and dead-letter behavior.

## Parameter components

RabbitMQ parameters have:

- a **component name**, such as `federation-upstream` or `shovel`;
- a **name** identifying the parameter within the component;
- an optional **virtual host** scope; and
- a **JSON value** containing the configuration.

List parameters with:

```bash
rabbitmqctl list_parameters
```

For a specific virtual host:

```bash
rabbitmqctl list_parameters --vhost /
```

To inspect parameters through the HTTP API:

```bash
curl -u guest:guest http://localhost:15672/api/parameters
```

## Add and clear parameters

Use `rabbitmqctl set_parameter` to create or update a parameter:

```bash
rabbitmqctl set_parameter <component> <name> '<json-value>' [--vhost <vhost>] 
```

For example, a federation upstream named `dc2-upstream` can be defined as:

```bash
rabbitmqctl set_parameter federation-upstream dc2-upstream '{"uri":"amqp://guest:guest@rabbitmq-dc2:5672","expires":3600000}' --vhost /
```

Clear a parameter when it is no longer needed:

```bash
rabbitmqctl clear_parameter federation-upstream dc2-upstream --vhost /
```

Parameter names should be stable and descriptive. Values containing passwords or credentials should be handled carefully, because parameter definitions may be visible to users with sufficient management or RabbitMQ permissions.

## Virtual hosts and scope

Virtual-host-specific parameters apply only within the selected virtual host:

```bash
rabbitmqctl set_parameter shovel my-job '{"src-uri":"amqp:///","src-queue":"source","dest-uri":"amqp:///","dest-queue":"destination"}' --vhost /
```

Cluster-wide parameters are supported by some RabbitMQ components, but virtual-host-specific parameters are the more common and safer scope. Always verify the parameter requirements for the installed RabbitMQ and plugin versions.

## Using policies instead

A policy applies parameters to resources matching a regular expression. For example:

```bash
rabbitmqctl set_policy dlx-policy \
  '^events\.' \
  '{"dead-letter-exchange":"dlx-events"}' \
  --apply-to queues \
  --priority 10 \
  --vhost /
```

List policies with:

```bash
rabbitmqctl list_policies --vhost /
```

Remove a policy with:

```bash
rabbitmqctl clear_policy dlx-policy --vhost /
```

When multiple policies match the same resource, RabbitMQ uses the policy with the highest priority. If priorities are equal, the behavior is determined by the policy name.

## HTTP API management

The management HTTP API exposes parameter operations. A parameter can be created with:

```bash
curl -u guest:guest -H 'content-type: application/json' \
  -X PUT \
  -d '{"value":{"uri":"amqp://guest:guest@rabbitmq-dc2:5672"}}' \
  http://localhost:15672/api/parameters/federation-upstream/%2F/dc2-upstream
```

The URL includes the virtual host. The `/` virtual host is URL-encoded as `%2F`.

To retrieve or delete the same parameter:

```bash
curl -u guest:guest http://localhost:15672/api/parameters/federation-upstream/%2F/dc2-upstream
curl -u guest:guest -X DELETE http://localhost:15672/api/parameters/federation-upstream/%2F/dc2-upstream
```

## Best practices

- Use descriptive names and keep parameter values as small and explicit as possible.
- Use virtual-host scope to prevent configuration from affecting unrelated workloads.
- Store credentials securely and prefer reusable secrets or credential providers where supported.
- Export and review broker definitions before and after configuration changes.
- Test parameter changes in a staging environment.
- Use policy priorities deliberately and document which policy owns each configuration area.
- Remove obsolete parameters and policies to avoid unexpected runtime behavior.

## Summary

RabbitMQ parameters provide runtime configuration for components such as federation and shovels, while policies apply parameter data to matching exchanges or queues. Manage them through `rabbitmqctl`, the management UI, or the HTTP API, and always account for virtual-host scope, permissions, and configuration backup.

