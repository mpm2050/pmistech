---
url: wcf-p1-0009
title: Dot NET
chapters:
  - WCF
subtitle: WCF Fault Contract நிரல் பிழை ஒப்பந்தி
description: In this post We know about **WCF Fault Contract நிரல் பிழை ஒப்பந்தி**
categories:
  - WCF
tags:
  - wcf
companies: []
date: 2025-05-25 09:00:00
lastmod: 2025-05-25 09:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

# WCF Fault Contract
In **Windows Communication Foundation (WCF)**, a Fault Contract is used to define and communicate errors from a WCF service to its clients in a structured and predictable way.
It allows a service to explicitly declare what types of errors it can return to clients.
## 1. Why do we need Fault Contracts?
Consider a WCF service that provides customer information.
When something goes wrong, such as an invalid customer ID, the service needs to inform the client about the error.
Without a Fault Contract:
- The client may receive an unexpected SOAP fault.
- Internal exception details may not be available.
- Error handling becomes less predictable.
With a Fault Contract:
- The service explicitly defines possible errors.
- The client knows what errors to expect.
- Errors can be handled using strongly typed exceptions.
## 2. Define a Fault Contract
Use the `[FaultContract]` attribute to declare the fault type in a service operation.
### Step 1: Create a fault data contract
```csharp
[DataContract]
public class CustomerFault
{
    [DataMember]
    public string ErrorCode { get; set; }
    [DataMember]
    public string ErrorMessage { get; set; }
}
```
This class defines the error information that will be sent to the client.
### Step 2: Define the service contract
```csharp
[ServiceContract]
public interface ICustomerService
{
    [OperationContract]
    [FaultContract(typeof(CustomerFault))]
    Customer GetCustomer(int customerId);
}
```
The `[FaultContract]` attribute declares that `GetCustomer()` can return a `CustomerFault`.
### Step 3: Throw a FaultException
```csharp
public class CustomerService : ICustomerService
{
    public Customer GetCustomer(int customerId)
    {
        if (customerId <= 0)
        {
            var fault = new CustomerFault
            {
                ErrorCode = "INVALID_ID",
                ErrorMessage = "Customer ID must be greater than zero."
            };
            throw new FaultException<CustomerFault>(
                fault,
                new FaultReason("Invalid customer ID")
            );
        }
        return new Customer();
    }
}
```
Instead of throwing a regular exception, the service throws a strongly typed `FaultException<CustomerFault>`.
## 3. Handle the Fault on the Client Side
The client catches the corresponding fault exception.
```csharp
try
{
    Customer customer = client.GetCustomer(-1);
}
catch (FaultException<CustomerFault> ex)
{
    Console.WriteLine(ex.Detail.ErrorCode);
    Console.WriteLine(ex.Detail.ErrorMessage);
}
```
The client can access the structured error information through `ex.Detail`.
## 4. Fault Contract vs Exception
| Feature | Exception | Fault Contract |
|---|---|---|
| Purpose | Handle application errors | Communicate service errors |
| Scope | Application runtime | WCF communication |
| Client visibility | Not necessarily exposed | Explicitly declared |
| Data structure | Exception properties | Data Contract |
| SOAP support | Not directly | Yes |
| Strongly typed | Yes | Yes, through `FaultException<T>` |
## 5. Types of FaultException
WCF provides two commonly used types:
**1. FaultException**
For simple error messages:
```csharp
throw new FaultException("Something went wrong.");
```
**2. FaultException<TDetail>**
For structured error information:
```csharp
throw new FaultException<CustomerFault>(fault);
```
The second approach is particularly useful when clients need error codes, descriptions, and additional information.
## 6. How Fault Contracts Work
The communication flow:
```goat
WCF Client
    |
    | Request: GetCustomer(0)
    v
WCF Service
    |
    | Validate Customer ID
    |
    | Invalid Customer ID
    v
FaultException<CustomerFault>
    |
    | SOAP Fault Response
    v
WCF Client
    |
    | Catch FaultException<CustomerFault>
    v
Handle Error
    |
    | Display ErrorCode
    | Display ErrorMessage
```
## 7. Important Points
- `[FaultContract]` is applied to service operation contracts.
- Fault details should be defined using `[DataContract]`.
- Use `FaultException<T>` to send structured error information.
- Clients can catch specific fault types.
- Avoid exposing internal exception details, database information, or stack traces to clients.
**In simple terms:** A WCF Fault Contract is an agreement between a service and its client about what errors the service can return and how those errors will be represented.