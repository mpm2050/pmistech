---
url: wcf-p1-0002
title: Dot NET
chapters:
  - WCF
subtitle: 0002 WCF VERSUS WEB SERVICE
description: In this post We know about **0002 WCF VERSUS WEB SERVICE**
categories:
  - WCF
tags:
  - wcf
companies: []
date: 2025-04-15 12:00:00
lastmod: 2025-04-15 12:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

## WCF vs Web Services (ASMX) – Key Differences
WCF (Windows Communication Foundation) provides more flexibility and advanced communication features than traditional ASP.NET Web Services (ASMX).
| # | Feature | WCF | Web Service (ASMX) |
|---|---|---|---|
| 1 | Attributes | `[ServiceContract]`, `[OperationContract]` | `[WebService]`, `[WebMethod]` |
| 2 | Protocols | HTTP, HTTPS, TCP, Named Pipes, MSMQ | Primarily HTTP |
| 3 | Hosting | IIS, WAS, Self-hosting, Windows Service | Primarily IIS |
| 4 | Services | Supports security, reliable messaging, transactions and interoperability | Provides basic web service capabilities and security |
| 5 | Serializer | DataContractSerializer | XmlSerializer |
| 6 | Client Generation | `SvcUtil.exe` | `WSDL.exe` |
| 7 | Exception Handling | Supports structured error handling using `FaultContract` and `FaultException<T>` | Uses SOAP faults |
| 8 | HashTable Serialization | Supported, subject to serialization requirements | Not directly supported by XmlSerializer |
| 9 | Bindings | Supports BasicHttpBinding, WSHttpBinding, NetTcpBinding, etc. | Primarily SOAP over HTTP |
| 10 | Multithreading | Supports concurrency configuration using `ServiceBehavior` | No equivalent built-in service concurrency configuration |
| 11 | Duplex Communication | Supports duplex, one-way and request-response communication | Does not natively support duplex communication |
## Quick Summary
| WCF | Web Service (ASMX) |
|---|---|
| Multiple communication protocols | Primarily HTTP |
| Multiple hosting options | Primarily IIS |
| Flexible binding configuration | Limited communication configuration |
| DataContractSerializer | XmlSerializer |
| FaultContract for structured errors | SOAP faults |
| Supports duplex communication | No native duplex support |
| Advanced concurrency configuration | More limited concurrency control |
| Enterprise-level service framework | Traditional XML/SOAP web service technology |
### Important Points to Remember
1. WCF uses `ServiceContract` and `OperationContract`; ASMX uses `WebService` and `WebMethod`.
2. WCF supports multiple protocols, whereas ASMX primarily uses HTTP.
3. WCF supports multiple hosting mechanisms.
4. WCF uses DataContractSerializer by default; ASMX uses XmlSerializer.
5. WCF supports duplex communication.
6. WCF provides advanced security, reliable messaging and transaction capabilities.
**Interview Tip:** The most important differences to remember are Protocols, Hosting, Attributes, Serialization, Bindings and Duplex Communication.
*Note: This comparison refers to traditional ASP.NET ASMX Web Services, not modern ASP.NET Core Web APIs.*