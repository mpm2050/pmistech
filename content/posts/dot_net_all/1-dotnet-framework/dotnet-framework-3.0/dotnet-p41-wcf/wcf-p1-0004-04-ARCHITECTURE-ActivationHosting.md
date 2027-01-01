---
url: wcf-p1-0004-04
title: Dot NET
chapters:
  - WCF
subtitle: 0004-04 WCF ARCHITECTURE ActivationHosting
description: In this post We know about **0004-04 WCF ARCHITECTURE ActivationHosting**
categories:
  - WCF
tags:
  - wcf
companies: []
date: 2025-05-10 21:00:00
lastmod: 2025-05-10 21:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

```mermaid
flowchart TB
   
    subgraph wcf["WCF Architecture"]
    
    subgraph applayer["Application"]
        APP1[Application 1]
        APP2[Application 2]        
    end
    subgraph contractlayer["Contracts"]
        A[Data]
        B[Message]
        sv[Service]
        pb[Policy & Binding]
    end
    subgraph servicelayer["Service Runtime"]
    direction TB
    subgraph servicelayer1
        tb[Throttling Behavior] 
        eb[Error Behaviort] 	
        mb[Metadata Behavior] 	
        ib[Instance Behavior] 	
    end
    subgraph servicelayer2
        txb[Transaction Behavior] 
        db[Dispatch Behavior] 	
        cb[Concurrency Behavior] 
        end
    end
    subgraph messagelayer["Messaging"]
        tc[Transport Channels]
        pc[Protocol Channels] 
    end
    subgraph hostinglayer["Activation & Hosting"]
        iis[IIS] 						
        was[Windows Activation Service] 
        sh[Self-hosting] 				
        ws[Windows Service] 	
    end
   
     applayer --> contractlayer
     contractlayer --> servicelayer
     servicelayer --> messagelayer
     messagelayer --> hostinglayer
end
```
# WCF Hosting
In **Windows Communication Foundation (WCF)**, hosting means running a WCF service inside a host environment so that client applications can access its operations.
A WCF service cannot receive client requests until it is hosted and made available through an endpoint.
WCF supports several hosting options.
## 1. Types of WCF Hosting
There are four commonly used hosting methods:
1. IIS Hosting
2. Windows Service Hosting
3. Self Hosting
4. WAS (Windows Process Activation Service) Hosting
| Hosting Type | Description | Suitable For |
|---|---|---|
| IIS Hosting | Hosts WCF services inside Internet Information Services | Web applications |
| Windows Service Hosting | Runs WCF services as Windows background services | Long-running services |
| Self Hosting | Application creates and manages its own service host | Console and desktop applications |
| WAS Hosting | Hosts services using Windows Process Activation Service | Advanced application hosting |

---

## 2. IIS Hosting
IIS (Internet Information Services) is Microsoft's web server.
WCF services can be hosted inside IIS, similar to ASP.NET web applications.
### Architecture
```goat
       Client Application
              |
              | HTTP / HTTPS
              |
              v
         IIS Web Server
              |
              v
         WCF Service
              |
              v
        Business Logic
              |
              v
           Database
```
### Implementation
Create a WCF service:
**ICustomerService.cs**
```csharp
[ServiceContract]
public interface ICustomerService
{
    [OperationContract]
    string GetCustomer(int id);
}
```
**CustomerService.svc.cs**
```csharp
public class CustomerService : ICustomerService
{
    public string GetCustomer(int id)
    {
        return "John";
    }
}
```
Create a `.svc` file:
**CustomerService.svc**
```asp
<%@ ServiceHost
    Language="C#"
    Service="MyApp.CustomerService" %>
```
Configure `web.config`:
```xml
<system.serviceModel>
    <services>
        <service name="MyApp.CustomerService">
            <endpoint
                address=""
                binding="basicHttpBinding"
                contract="MyApp.ICustomerService" />
        </service>
    </services>
</system.serviceModel>
```
When hosted in IIS, the service can be accessed through:
```goat
http://localhost/MyApp/CustomerService.svc
```
**Advantages:**
- IIS manages service activation.
- Supports HTTP and HTTPS hosting.
- Provides application pool management.
- Supports automatic process recycling.

---

## 3. Windows Service Hosting
A WCF service can run as a Windows Service.
A Windows Service runs in the background without requiring a user to log in.
### Architecture
```goat
       Client Application
              |
              v
        WCF Endpoint
              |
              v
       Windows Service
              |
              v
         WCF Service
              |
              v
        Business Logic
```
### Implementation
Create a Windows Service and initialize `ServiceHost`.
```csharp
public class CustomerWindowsService : ServiceBase
{
    private ServiceHost _host;
    protected override void OnStart(string[] args)
    {
        _host = new ServiceHost(typeof(CustomerService));
        _host.Open();
    }
    protected override void OnStop()
    {
        if (_host != null)
        {
            _host.Close();
        }
    }
}
```
Here:
- `OnStart()` starts the WCF service.
- `ServiceHost` manages the service.
- `Open()` makes the service available.
- `OnStop()` closes the service.
**Advantages:**
- Runs continuously in the background.
- Starts automatically with Windows.
- Suitable for long-running enterprise services.

---

## 4. Self Hosting
In Self Hosting, the application itself creates and manages the WCF service host.
You can host WCF inside:
- Console applications
- Windows Forms applications
- WPF applications
- Other .NET applications
### Implementation
Create a console application.
```csharp
using System;
using System.ServiceModel;
class Program
{
    static void Main()
    {
        using (ServiceHost host =
            new ServiceHost(typeof(CustomerService)))
        {
            host.Open();
            Console.WriteLine("WCF Service Started");
            Console.ReadLine();
            host.Close();
        }
    }
}
```
Configure the endpoint:
```xml
<system.serviceModel>
    <services>
        <service name="MyApp.CustomerService">
            <endpoint
                address="http://localhost:8080/CustomerService"
                binding="basicHttpBinding"
                contract="MyApp.ICustomerService" />
        </service>
    </services>
</system.serviceModel>
```
**Advantages:**
- Complete control over service lifetime.
- Does not require IIS.
- Easy to develop and test.
- Supports different hosting environments.
**Disadvantages:**
- Application must remain running.
- You must manage service startup and shutdown.
- Requires additional configuration for production deployment.

---

## 5. WAS Hosting
WAS stands for **Windows Process Activation Service**.
It is a component of IIS that manages application activation and worker processes.
Unlike traditional IIS hosting, WAS supports activation over multiple protocols.
Supported protocols include:
- HTTP
- TCP
- Named Pipes
- MSMQ
### Architecture
```goat
          Client Application
                  |
                  v
             WAS Server
                  |
          --------------
---

          |       |       |
         HTTP    TCP    MSMQ
          |       |       |
          --------------
---

                  |
             WCF Service
                  |
             Business Logic
```
**Advantages:**
- Supports non-HTTP protocols.
- Provides automatic service activation.
- Supports application pool management.
- Does not require the service to be continuously running.

---

## 6. WCF Hosting Comparison
| Feature | IIS | Windows Service | Self Hosting | WAS |
|---|---|---|---|---|
| Requires IIS | Yes | No | No | Yes |
| Automatic activation | Yes | No (service startup) | No | Yes |
| Background execution | Yes | Yes | Depends on application | Yes |
| HTTP support | Yes | Yes | Yes | Yes |
| TCP support | With suitable WAS hosting | Yes | Yes | Yes |
| Process management | IIS | Windows Service Control Manager | Application | WAS |
| Production suitability | Yes | Yes | Depends on implementation | Yes |

---

## 7. WCF Hosting Lifecycle
Regardless of the hosting method, the `ServiceHost` class manages the WCF service lifecycle.
Important methods:
| Method | Purpose |
|---|---|
| `new ServiceHost()` | Creates the service host |
| `Open()` | Starts accepting requests |
| `Close()` | Gracefully shuts down the service |
| `Abort()` | Immediately terminates the host |
### Lifecycle Diagram
```goat
       Create ServiceHost
               |
               v
          Configure
               |
               v
             Open()
               |
               v
        Service Running
               |
               v
         Client Requests
               |
               v
        Process Operations
               |
               v
            Close()
               |
               v
          Service Stopped
```

---

## 8. WCF Hosting vs WCF Endpoint
These concepts are related but serve different purposes.
| WCF Hosting | WCF Endpoint |
|---|---|
| Defines where and how the service runs | Defines how clients communicate with the service |
| IIS, Windows Service, Self Hosting, WAS | Address, Binding, Contract |
| Manages service lifecycle | Defines communication configuration |
For example:
```goat
          IIS (Hosting)
               |
               v
         WCF Service
               |
               v
           Endpoint
               |
       -------------
---

       |       |      |
    Address Binding Contract
```
## 9. Important Interview Questions
1. What is WCF Hosting?
2. What are the different WCF hosting methods?
3. What is the difference between IIS Hosting and Self Hosting?
4. What is `ServiceHost`?
5. What is the purpose of a `.svc` file?
6. What is Windows Process Activation Service (WAS)?
7. Can WCF run without IIS?
8. How do you host WCF in a Windows Service?
9. What is the difference between `Open()`, `Close()`, and `Abort()`?
10. Which WCF hosting method is suitable for enterprise applications?
### Key Takeaway
**WCF Hosting determines where and how a WCF service runs, while WCF Endpoints determine how clients access that service.**
Remember the four common hosting methods: **IIS, Windows Service, Self Hosting, and WAS.**
*Note: These hosting examples apply to classic .NET Framework WCF. Microsoft's modern .NET platform does not include the original WCF server implementation.*