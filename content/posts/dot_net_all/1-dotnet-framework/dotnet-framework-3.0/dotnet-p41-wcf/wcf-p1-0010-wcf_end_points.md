---
url: wcf-p1-0010
title: Dot NET
chapters:
  - WCF
subtitle: Endponts
description: In this post We know about **Endponts**
categories:
  - WCF
  - நூல்கள்
tags:
  - wcf
companies: []
date: 2025-05-29 00:00:00
lastmod: 2025-05-29 00:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

# WCF Endpoints
In **Windows Communication Foundation (WCF)**, an Endpoint is the entry point through which a client communicates with a WCF service.
Every WCF endpoint defines three essential components, commonly known as the **ABC of WCF**:
1. **A – Address**
2. **B – Binding**
3. **C – Contract**
## 1. Address
The Address specifies where the WCF service is located.
It tells the client the location or URL to access the service.
Example:
```text
http://localhost:8080/CustomerService
```
Common address schemes:
| Protocol | Address Example |
|---|---|
| HTTP | `http://localhost:8080/Service` |
| HTTPS | `https://localhost:8080/Service` |
| TCP | `net.tcp://localhost:8080/Service` |
| Named Pipes | `net.pipe://localhost/Service` |
| MSMQ | `net.msmq://localhost/private/Service` |
## 2. Binding
Binding defines how the client and service communicate.
It specifies:
- Communication protocol
- Message encoding
- Security settings
- Transport settings
- Message size limits
Common WCF bindings:
| Binding | Purpose |
|---|---|
| `BasicHttpBinding` | Basic SOAP communication using HTTP |
| `WSHttpBinding` | SOAP communication with WS-* features |
| `NetTcpBinding` | High-performance TCP communication |
| `NetNamedPipeBinding` | Communication between processes on the same machine |
| `NetMsmqBinding` | Queued communication using MSMQ |
| `WebHttpBinding` | HTTP communication using REST-style services |
Example:
```xml
<bindings>
    <basicHttpBinding>
        <binding name="CustomerBinding">
            <security mode="None" />
        </binding>
    </basicHttpBinding>
</bindings>
```
## 3. Contract
Contract defines what functionality the WCF service provides.
It describes the operations available to clients and the data exchanged.
There are four important types of WCF contracts:
| Contract | Purpose |
|---|---|
| Service Contract | Defines service operations |
| Operation Contract | Defines individual service methods |
| Data Contract | Defines data exchanged between client and service |
| Fault Contract | Defines errors communicated to clients |
Example:
```csharp
[ServiceContract]
public interface ICustomerService
{
    [OperationContract]
    string GetCustomer(int customerId);
}
```
## 4. WCF Endpoint Configuration
You can configure endpoints using `web.config` or `app.config`.
Example:
```xml
<system.serviceModel>
    <services>
        <service name="MyApp.CustomerService">
            <endpoint
                address=""
                binding="basicHttpBinding"
                contract="MyApp.ICustomerService" />
            <endpoint
                address="mex"
                binding="mexHttpBinding"
                contract="IMetadataExchange" />
        </service>
    </services>
    <behaviors>
        <serviceBehaviors>
            <behavior>
                <serviceMetadata httpGetEnabled="true" />
            </behavior>
        </serviceBehaviors>
    </behaviors>
</system.serviceModel>
```
Here:
- `address=""` – Uses the base service address.
- `binding="basicHttpBinding"` – Uses HTTP SOAP communication.
- `contract="MyApp.ICustomerService"` – Specifies the service contract.
- `address="mex"` – Exposes the metadata exchange endpoint.
## 5. Multiple Endpoints in WCF
A single WCF service can expose multiple endpoints.
For example, the same service can support both HTTP and TCP clients.
```xml
<service name="MyApp.CustomerService">
    <!-- HTTP Endpoint -->
    <endpoint
        address="http"
        binding="basicHttpBinding"
        contract="MyApp.ICustomerService" />
    <!-- TCP Endpoint -->
    <endpoint
        address="tcp"
        binding="netTcpBinding"
        contract="MyApp.ICustomerService" />
</service>
```
This allows different clients to communicate with the same service using different bindings.
## 6. WCF Endpoint Architecture
```text
             WCF Service
                  |
        -------------------
---

        |         |          |
     Endpoint 1 Endpoint 2 Endpoint 3
        |         |          |
     Address   Address    Address
     Binding   Binding    Binding
     Contract  Contract   Contract
        |         |          |
      HTTP       TCP       Named Pipe
        |         |          |
     Client 1  Client 2   Client 3
```
## 7. Endpoint vs Service Contract vs Binding
| Component | Responsibility | Example |
|---|---|---|
| Endpoint | Entry point for communication | `http://localhost:8080/Customer` |
| Address | Where the service is located | URL |
| Binding | How communication happens | `BasicHttpBinding` |
| Contract | What operations are available | `ICustomerService` |
### Key Takeaways
- Every WCF endpoint consists of Address, Binding, and Contract.
- A service can expose multiple endpoints.
- Different endpoints can use different bindings.
- Clients must use compatible bindings and contracts.
- Metadata Exchange (MEX) endpoints allow clients to retrieve service metadata.
**Remember: ABC = Address + Binding + Contract.** This is one of the fundamental concepts of WCF architecture.