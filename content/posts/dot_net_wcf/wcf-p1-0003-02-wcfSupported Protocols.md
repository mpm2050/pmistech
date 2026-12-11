---
url: wcf-p1-0003-02
title: "Dot Net WCF"
subtitle:  0003-02 Supported Protocols
date: 2012-03-28 03:11:55

description: ""

chapters: 
    - WCF
categories:
 - WCF
tags:
 - wcf

---

## WCF Supported protocol:

| Protocol    | Description                                                 | Common WCF Binding              |
| ----------- | ----------------------------------------------------------- | ------------------------------- |
| HTTP        | Communication over the web using HTTP                       | BasicHttpBinding, WSHttpBinding |
| HTTPS       | Secure HTTP communication using SSL/TLS                     | BasicHttpBinding, WSHttpBinding |
|             |                                                             | WSDualHttpBinding               |
| TCP         | High-performance network communication                      | NetTcpBinding                   |
| Named Pipes | Communication between applications on the same machine      | NetNamedPipeBinding             |
| MSMQ        | Message-based communication using Microsoft Message Queuing | NetMsmqBinding                  |
|             |                                                             | NetMsmqBinding                  |
|             |                                                             | NetNamedPipeBinding             |
|             |                                                             | NetPeerTcpBiding                |
|             |                                                             | NetTcpBiding                    |