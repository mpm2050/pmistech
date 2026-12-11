---

url: wcf-p1-0004-01
title: "Dot Net WCF"
subtitle: 0004-01 Fundamental - EndPoint Contract Types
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

- WCF Service expose collection of endpoints
- Each endpoint is a portal for cummunicating with the world
- All comunication takes place is endpoints

## Components of EndPoint

## Usage

```goat

           .--- Address      .------- Service
           |                 |
EndPoint --+--- Binding      +------- Data
           |                 |
           .--- Contract ----+------- Message
                             |
                             +------- Policy and Binding
                               


```

