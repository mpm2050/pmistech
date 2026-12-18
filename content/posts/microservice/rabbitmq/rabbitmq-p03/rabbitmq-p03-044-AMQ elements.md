---
url: rabbitmq-p03-044
title: RabbitMQ
chapters:
  - 03 Architecture and Messaging
subtitle: '044: AMQ elements'
description: 'In this post we will see about - 044: AMQ elements'
categories:
  - Message Broker
  - RabbitMQ
tags:
  - reference
  - value
companies: []
date: 2025-12-10 18:00:00
lastmod: 2025-12-10 18:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
---

## AMQ four model elements:

1.  Message Flow: It explains the message life cycle
2.  Exchanges: It accepts messages from publisher, and then routes to the Message Queues
3.  Message Queues: It stores messages in memory or disk and delivers messages to the consumers
4. Bindings: It specifies the relationship between an exchange and a message queue that tells how to route messages to the right Message Queues

```mermaid
flowchart LR
    subgraph wcf["AMQP Stack"]
direction TB
        subgraph applayer["Virtual Host1"]
            direction TB
            subgraph systemLayer["Exchanges"]
                direction LR
                Exch1[Topic] 
                Exch2[Fanout]
                Exch3[Direct]
            end

            subgraph systemLayer2["Bindings"]
                direction LR
                    B1["logs.*"]
                    B2["*.stock"]
                    B21["*"]
                    B2["service_call"]
            end

            subgraph systemLayer21["Queues"]
                direction LR
                    Q1[Queue 1]
                    Q2[Queue 2]
                    Q3[Queue 3]            
                    Q4[Queue 4]
                    Q5[Queue 5]
                    Q6[Queue 6]  
            end

        Exch1 --> B2 --> Q2
        Exch1 --> B1 --> Q1
        Exch2 --> B21 --> Q3
        Exch2 --> B21 --> Q4
        Exch2 --> B21 --> Q5

        Exch3 --servicecall--> Q6

            end

     subgraph applayervh2["Virtual Host 2"]
            direction TB
            subgraph systemLayervh2["Exchanges"]
                direction LR
                Exch1vh2[Topic] 
                Exch2vh2[Fanout]
                Exch3vh2[Direct]
            end

            subgraph systemLayer2vh2["Bindings"]
                direction LR
                    B1vh2["logs.*"]
                    B2vh2["*.stock"]
                    B21vh2["*"]
                    B2vh2["service_call"]
            end

            subgraph systemLayer21vh2["Queues"]
                direction LR
                    Q1vh2[Queue 1]
                    Q2vh2[Queue 2]
                    Q3vh2[Queue 3]            
                    Q4vh2[Queue 4]
                    Q5vh2[Queue 5]
                    Q6vh2[Queue 6]  
            end

        Exch1vh2 --> B2vh2 -->  Q2vh2
        Exch1vh2 --> B1vh2 -->  Q1vh2
        Exch2vh2 --> B21vh2 --> Q3vh2
        Exch2vh2 --> B21vh2 --> Q4vh2
        Exch2vh2 --> B21vh2 --> Q5vh2

        Exch3vh2 --servicecallvh2--> Q6vh2
   end


end
```