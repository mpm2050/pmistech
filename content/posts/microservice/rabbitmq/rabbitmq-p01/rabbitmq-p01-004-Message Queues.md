---
url: "rabbitmq-p01-004"
title: "RabbitMQ"
subtitle: "004: Message Queues"
date: "2026-12-12 00:59:08"
description: ""
chapters:
  - "01 Getting Started"
categories:
  - "Dot Net"
tags:
  - "reference"
  - "value"
---

```mermaid
flowchart LR  
    subgraph wcf["Message Queue"]
    
    subgraph applayer["Application Layer"]
        APP1[Application 1]
        APP2[Application 2] 
        APPn[Application n]        
    end

    subgraph systemLayer["Message Queue System"]
        AQ1[Queue1]
        AQ2[Queue2]
        AQn[Queuen]
    end

    subgraph systemLayer2["Queue System"]
        CA1[Consumer Application 1]
        CA2[Consumer Application 2]
        CAn[Consumer Application n]
    end

    APP1 --> systemLayer
    APP2 --> systemLayer
    APPn --> systemLayer
    AQ1 --> AQ2
    AQ2 --> AQn

    systemLayer --> CA1
    systemLayer --> CA2
    systemLayer --> CAn

    
end
```