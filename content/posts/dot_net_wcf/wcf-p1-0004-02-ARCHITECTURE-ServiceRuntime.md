---

url: wcf-p1-0004-02
title: "Dot Net WCF"
subtitle: 0004-02 WCF ARCHITECTURE ServiceRuntime
date: 2012-04-05 03:20:51

description: ""

chapters: 
    - WCF
categories:
 - WCF
tags:
 - wcf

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

