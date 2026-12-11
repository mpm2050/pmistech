---

url: wcf-p1-0000
title: "Dot Net WCF"
subtitle: What is WCF
date: 2012-04-11 01:15:20
description: ""
chapters: 
 - WCF
categories:
 - WCF
tags:
 - wcf

---

## What

- Create Network distributed services
- A Service Oriented technology
- Interoperability is fundametal of WCF
- WCF Provides a common platform for all .Net communication
- Interoperability is main feature

## Usage

```goat

      .--- Build     ---.
      |                 |
WCF --+--- Configure ---+--- Distributed services
      |                 |
      .--- Deploy    ---.


```

```goat

                   .--- Webservice --.
                   |                 |
Interoperability --+--- Remoting ----+
                   |                 |
                   +--- MSMQ    -----+
                   |                 |
                   .--- COM+    -----.


       .---> WSE 
       |             
 WCF --+---> Messaging
       |             
       +---> .Net Remoting
       |                 
       .---> Enterprise services
       |
       .---> ASMX (Interop with other platform)

```

## Advantage

- Smoothly interoperable with other services easy while compare to the .Net Remoting
- Small change in WCF configuration will create / chaging Security binding is very easy

## Disadvantages
- Making correct frsign for the requirement is littelbit difficult
