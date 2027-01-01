---
url: wcf-p1-0017
title: Dot NET
chapters:
  - WCF
subtitle: 17. WCF EXCEPTION HANDLING
description: In this post We know about **17. WCF EXCEPTION HANDLING**
categories:
  - WCF
tags:
  - wcf
companies: []
date: 2025-04-11 21:00:00
lastmod: 2025-04-11 21:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

- If Service throw error it will not reach the client side
- WCF provides option to handles and convey error to client from service using SOAP Fault Contract
## 1. Create Contract
```c#
[ServiceContract]
public interface IService1
{
    [OperationContract]
    int divide(int num1, int num2);
    // TODO: Add your service operations here
}
```
## 2. Implement at Service
```c#
public interface Service1:IService1
{
    
    public int divide(int num1, int num2)
    {
        return num1 /  num2;
    }
    
}
```
## 3. Consume the service and make error
If we send request to server like divide 10 / 0 means we get error. But the client not know the error
use try catch to resolve the problem
```c#
public interface Service1:IService1
{
    
    public int divide(int num1, int num2)
    {
        try
        {
            return num1 /  num2;
        }
        catch(Exception ex){
            return 10;
        }
    }
    
}
```
the erro is handled but it will not reac the client. To reach client we shoud use FaultException
```c#
public interface Service1:IService1
{
    
    public int divide(int num1, int num2)
    {
        try
        {
            return num1 /  num2;
        }
        catch(Exception ex){
            throw new FaultException("Error while dividing number");
        }
    }
    
}
```
## 4 Custom Exception
 It is also possible to create a custom type to send the error message using FaultContract.
 
```c#
[ServiceContract]
public interface IService1
{
    [OperationContract]
    [FaultContract(typeof(CustomException))]
    int divide(int num1, int num2);
    // TODO: Add your service operations here
}
```