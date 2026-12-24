---
url: rabbitmq-p02-022
title: RabbitMQ
chapters:
  - 02 Configuring RabbitMQ
subtitle: '022: Windows-specific default location'
description: 'In this post we will see about - 022: Windows-specific default location'
categories:
  - Message Broker
  - RabbitMQ
tags:
  - reference
  - value
companies: []
date: 2025-08-16 18:00:00
lastmod: 2025-08-16 18:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

## Windows-Specific Default Location

On Windows, RabbitMQ configuration can use:

```text
%APPDATA%\RabbitMQ\rabbitmq.conf
```

`%APPDATA%` points to the current user's application data folder.

Verify the active configuration with:

```powershell
rabbitmq-diagnostics environment
```

