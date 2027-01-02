---
url: oops-p1-0006
title: OOPS
chapters:
  - OOPS
subtitle: 0006. Constructor and Destructor
description: In this post We know about **0006. Constructor and Destructor**
categories:
  - OOPs
tags:
  - OOP
companies: []
date: 2007-11-07 09:00:00
lastmod: 2007-11-07 09:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
seemorepages: []
draft: false
---
## What?
**Constructor**: Initializes an object when it is created.  
**Destructor**: Cleans up resources when an object is destroyed.


```csharp
class MyClass {
    public MyClass() {
        Console.WriteLine("Constructor called");
    }
    ~MyClass() {
        Console.WriteLine("Destructor called");
    }
}
```
## Types
### Static Constructor
A static constructor is a special constructor used to initialize static members of a class. It is called automatically only once before the class is used for the first time.

#### Syntax

```csharp
class Employee
{
    static string CompanyName;
    // Static Constructor
    static Employee()
    {
        CompanyName = "ABC Technologies";
        Console.WriteLine("Static Constructor Called");
    }
    public static void Display()
    {
        Console.WriteLine(CompanyName);
    }
}
class Program
{
    static void Main()
    {
        Employee.Display();
        Employee.Display();
    }
}
```

#### Output

- Static Constructor Called
- ABC Technologies
- ABC Technologies

Notice that the static constructor is executed only once, even though Display() is called twice.

### Uses of Static Constructor

### 1. Initialize Static Variables
```csharp
class Config
{
    public static string ConnectionString;
    static Config()
    {
        ConnectionString = "Server=localhost;Database=TestDB";
    }
}
```
### 2. Load Configuration Data
```csharp
class AppSettings
{
    public static Dictionary<string, string> Settings;
    static AppSettings()
    {
        Settings = LoadSettings();
    }
}
```
### 3. Singleton Pattern Initialization
```csharp
class Singleton
{
    public static readonly Singleton Instance;
    static Singleton()
    {
        Instance = new Singleton();
    }
    private Singleton() { }
}
```
### 4. One-Time Setup for a Class
```csharp
class Logger
{
    static Logger()
    {
        Console.WriteLine("Logger initialized");
    }
}
```

## Important Interview Points

- Feature	Static ConstructorAccess Modifier	Not allowed
- Parameters	Not allowed
- Overloading	Not allowed
- Called By	CLR automatically
- Execution Count	Once per AppDomain
- Purpose	Initialize static members
- Invocation	Cannot call explicitly

## Static Constructor vs Instance Constructor
```csharp
class Test
{
    static Test()
    {
        Console.WriteLine("Static Constructor");
    }
    public Test()
    {
        Console.WriteLine("Instance Constructor");
    }
}

Test t1 = new Test();
Test t2 = new Test();
```

## Output

```
Static Constructor
Instance Constructor
Instance Constructor
Static constructor → called once.
Instance constructor → called every time an object is created.

```
### Interview Answer (Short)

- A static constructor is used to initialize static data or perform one-time setup for a class.
- It has no access modifier, cannot take parameters, and is automatically executed once by the CLR before the first instance is created or any static member is accessed.

## Types of Constructors in C#

### 1. Default Constructor
- A constructor with no parameters.
```csharp
class Employee
{
    public Employee()
    {
        Console.WriteLine("Default Constructor");
    }
}
```
### 2. Parameterized Constructor
- Accepts parameters to initialize objects.
```csharp
class Employee
{
    string name;
    public Employee(string empName)
    {
        name = empName;
    }
}
```
#### Usage:
Employee emp = new Employee("John");
### 3. Copy Constructor
- Creates a new object by copying another object's values.
```csharp
class Employee
{
    public string Name;
    public Employee(string name)
    {
        Name = name;
    }
    public Employee(Employee emp)
    {
        Name = emp.Name;
    }
}
```
### 4. Static Constructor
- Initializes static members. Called only once.
```csharp
class Employee
{
    static Employee()
    {
        Console.WriteLine("Static Constructor");
    }
}
```
Features:
No access modifier
No parameters
Called automatically by CLR
Executes once
### 5. Private Constructor
Prevents object creation from outside the class.

```csharp
class Singleton
{
    private Singleton()
    {
    }
}
```


Commonly used in:
Singleton Pattern
Utility classes

### 6. Constructor Overloading

- Multiple constructors with different parameter lists.

```csharp
class Employee
{
    public Employee()
    {
    }
    public Employee(string name)
    {
    }
    public Employee(string name, int age)
    {
    }
}
```
### 7. Destructor (Special Member)
- Executed before object destruction by Garbage Collector.

```csharp
class Employee
{
    ~Employee()
    {
        Console.WriteLine("Destructor Called");
    }
}
```

## Interview Summary

- Constructor Type	PurposeDefault	
- CREATE  object with default values
- Parameterized	Initialize with user values
- Copy	Copy data from another object
- Static	Initialize static members
- Private	Restrict object creation
- Overloaded	Provide multiple initialization options
- Destructor	Cleanup before object removal

### Most commonly asked in interviews: 

- Default Constructor, 
- Parameterized Constructor, 
- Copy Constructor, 
- Static Constructor, 
- Private Constructor, and 
- Constructor Overloading.


## static constructor and a Singleton

A static constructor and a Singleton both ensure something happens only once, but they solve different problems.

| Static Constructor	               | Singleton                                                |
|---|---|
| Initializes a type once.	           | Creates only one object instance.                        |        
| Cannot be called explicitly.	       | Instance is obtained through a property/method.          |        
| Works with static members only.	   | Can contain instance members and implement interfaces.   |        
| CLR automatically calls it.	       | Application controls creation.                           |    
| No object exists.	                   | Exactly one object exists.                               |    