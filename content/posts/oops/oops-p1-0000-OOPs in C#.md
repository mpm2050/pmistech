---
url: oops-p1-0000
title: OOPS
chapters:
  - OOPS
subtitle: OOPs Concepts in C#
description: The four pillars of Object-Oriented Programming
categories:
  - OOPs
tags:
  - Abstraction
  - Encapsulation
  - Inheritance
  - OOP
  - Polymorphism
companies: []
date: 2007-10-13 00:00:00
lastmod: 2007-10-13 00:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
seemorepages: []
draft: false
---
The four pillars of Object-Oriented Programming are Encapsulation, Abstraction, Inheritance, and Polymorphism



```mermaid
classDiagram
      1.Encapsulation -- Class
      2.Abstraction <|-- Abstract Class
      2.Abstraction <|-- Interfaces
      3.Inheritance <|-- Acquire Assets
      4.Polymorphism <|-- RunTime
      4.Polymorphism <|-- CompileTime
      4 Pillars -- 1.Encapsulation
      4 Pillars -- 2.Abstraction
      4 Pillars -- 3.Inheritance
      4 Pillars -- 4.Polymorphism
```

## Understanding of the OOPs concepts

```mermaid
---
config:
  treeView:
    showIcons: true
---
treeView-beta
   1. Encapsulation   
      1. Class      
         1. Data      
         2. Method      
         3. Types         
            1. Sealed         
            2. Partial   
      2. Constructor      
         1. Static   
      3. Destructor   
      4. Properties      
         1. Getter      
         2. Setter
      5. Object
      6. Access Modifiers
         1. Private
         2. Public
         3. Internal
         4. Protected
   2. Abstraction
      1. Abstract Class
      2. Interfaces
   3. Inheritance
   4. Polymorphism   
      1. Compiletime      
         1. Overload   
      2. Runtime      
         1. Override

```

```mermaid
graph TB
    A[OOPs] -->B(4 Pillars)
    B --> |1| C[Encapsulation]
    B --> |2| D[Abstraction]
    B --> |3| E[Inheritance]
    B --> |4| F[Polymorphism]
    C --> |1.1| C11{Bundles}
    C --> |1.2| C12{Restricts Direct Access}
    C --> |1.3| C13{Enhances}
    C11 --> H[Data]
    C11 --> I[Methods]
    C12 --> H
    C13 --> H1[Security]
    C13 --> H2[Maintainability]
    D --> |2.1| D21{Hides}
    D --> |2.2| D22{Exposes}
    D21 --> N[Implemented Details]
    D22 --> O[Essential function]
    E --> |3.1| E31{Acquires}
    E --> |3.2| E32{Promotes}
    E31 --> |3.1| E312[Class 2]
    E32 --> |3.2| E321[Code Reusability]
    F --> |4.1| F41{Takes many forms}
    F41 --> |4.1| F411[Compile Time]
    F41 --> |4.2| F412[Run Time]
    F411 --> |4.1| F4111[Method Overloading]
    F411 --> |4.2| F4112[Operator Overloading]
    F412 --> |4.2| F4121[Method Overriding]
    H --> J[Class 1]
    I --> F411
    I --> F412
    I --> J
    J --> E31
    N --> P[Interfaces]
    N --> Q[Abstract Class]
    O --> P
    O --> Q
```
## Overview of the Four Pillars
### 1. Encapsulation
- Bundles data and methods inside a class.
- Restricts direct access to internal data.
- Enhances security and maintainability.
### 2. Abstraction
- Hides internal implementation details.
- Exposes only essential functionality.
- Achieved via abstract classes and interfaces.
### 3. Inheritance
- Allows one class to acquire properties and - behavior of another.
- Promotes code reuse and hierarchical design.
### 4. Polymorphism
- Means “many forms.”
- Allows the same method to behave differently - depending on the object.
- Achieved via method overloading and overriding.


