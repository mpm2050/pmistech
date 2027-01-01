---
url: soft-architec-p1-0001
title: Software Security
chapters:
  - Software Security
subtitle: Authentication
description: In this post We know about **Authentication**
categories:
  - Software Architecture
tags:
  - SAML
  - OAuth 2.0
  - OIDC
companies: []
date: 2007-12-20 21:00:00
lastmod: 2007-12-20 21:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
## 🐇 RabbitMQ in Architecture
- **Category**: Middleware / Messaging Layer.  
- **Role**: Enables asynchronous communication between services.  
- **Architectural Use**:  
  - In **microservices architecture**, RabbitMQ sits in the *integration layer* to decouple services.  
  - Supports **event-driven architecture** by handling message queues, topics, and routing.  
---
## 🌍 Terraform in Architecture
- **Category**: Infrastructure-as-Code (IaC).  
- **Role**: Automates provisioning of servers, networks, and cloud resources.  
- **Architectural Use**:  
  - Defines the **deployment architecture** (clusters, VMs, containers).  
  - Ensures reproducibility and scalability across environments (dev, staging, prod).  
---
## 🔗 How They Fit Together
- **Terraform** → builds the infrastructure (VMs, Kubernetes, networking).  
- **RabbitMQ** → runs inside that infrastructure, providing the messaging backbone.  
- Together, they form part of a **distributed system architecture**:
  - Terraform = *foundation layer* (infra).  
  - RabbitMQ = *communication layer* (messaging).  
---
## ✅ Key Takeaway
- **RabbitMQ** is an **architectural component** for communication.  
- **Terraform** is an **architectural tool** for infrastructure automation.  
- Both are not “principles” but **practical elements of architecture** — RabbitMQ at runtime, Terraform at provisioning time.  
