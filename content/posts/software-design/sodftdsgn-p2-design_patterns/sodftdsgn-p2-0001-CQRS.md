---
url: sodftdsgn-p2-0001
title: Design Patterns
chapters:
  - Design Patterns
subtitle: 0001 CQRS
description: In this post We know about **0001 CQRS**
categories:
  - Design Patterns
tags:
  - CQRS
companies: []
date: 2014-09-30 18:00:00
lastmod: 2014-09-30 18:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
**CQRS** stands for **Command Query Responsibility Segregation**. It’s a software design pattern that separates the operations that 
1. **change data** (commands) from 
2. those that **read data** (queries). 
This separation allows each side to be optimized independently, which can lead to better performance, scalability, and maintainability—especially in complex systems.
### Why use CQRS?
- **Commands**: Handle actions like “
CREATE  order” or “update profile.” These change the system’s state.
- **Queries**: Handle requests like “get order details” or “list all users.” These only read data.
- **Benefits**: You can scale reads and writes separately, simplify your models, and even use different data stores for each side.
### Real-world example:
In an e-commerce app:
- A **command** might be: `PlaceOrderCommand` → updates inventory, creates invoice.
- A **query** might be: `GetOrderHistoryQuery` → fetches past orders for a user.
CQRS is often used with **event sourcing** and **microservices**, but it’s not always necessary—especially for simpler CRUD applications.




