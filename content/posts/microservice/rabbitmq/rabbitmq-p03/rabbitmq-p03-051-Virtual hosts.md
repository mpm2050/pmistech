---
url: rabbitmq-p03-051
title: RabbitMQ
chapters:
  - 03 Architecture and Messaging
subtitle: '051: Virtual hosts'
description: 'In this post we will see about - 051: Virtual hosts'
categories:
  - Message Broker
  - RabbitMQ
tags:
  - reference
  - value
companies: []
date: 2026-01-05 03:00:00
lastmod: 2026-01-05 03:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
---

Clients have an option to select a Virtual Host from the Virtual Host list. The
command line tool rabbitmqctl manages Virtual Hosts. Authorization mechanism
of each Virtual Host could be different. Clients have to choose one of the Virtual
Hosts, since a Client cannot be allowed to connect to another Virtual Host while
connected to one Virtual Host