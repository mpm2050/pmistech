---
url: wpf-iqs-p1-0001
title: Dot NET
chapters:
  - WPF IQs
subtitle: XAML
description: ' '
categories:
  - WPF
tags:
  - Questions
companies: []
date: 2026-08-14 06:00:00
lastmod: 2026-08-14 06:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

### **Beginner-Level Questions**
1. **What is WPF?**
   
   - Windows Presentation Foundation is a UI framework for building Windows desktop applications with rich user interfaces using XAML and .NET.
2. **What is XAML?**
   
   - XAML (eXtensible Application Markup Language) is a declarative language used to define UI elements in WPF.
3. **Difference between WPF and WinForms?**
   
   - WPF uses XAML, supports better styling, animations, data binding, and has a modern rendering engine (DirectX). WinForms is older and more limited in these areas.
4. **What is a Dependency Property?**
   
   - A special type of property in WPF that supports data binding, animation, default values, and property change notifications.
5. **What is the difference between a `## StackPanel` and a `WrapPanel`?**
   
   - `## StackPanel` stacks elements vertically or horizontally. `WrapPanel` wraps content to the next line or column when there is no space.

---

### 🔸 **Intermediate-Level Questions**
6. **Explain the WPF Application Lifecycle.**
   
   - Starts with `App.xaml`, then goes to `MainWindow`, handles events like `Startup`, `Activated`, `Deactivated`, and ends with `Exit`.
7. **What is the MVVM pattern?**
   
   - Model-View-ViewModel separates UI (`View`), data (`Model`), and logic (`ViewModel`). It facilitates easier testing and maintenance.
8. **What is Data Binding in WPF?**
   
   - The mechanism by which UI elements bind to data sources (e.g., ViewModel properties).
9. **Explain the different binding modes.**
   
   - `OneWay`, `TwoWay`, `OneTime`, `OneWayToSource`.
10. **What are Triggers in WPF?**
    
    - Used to change property values based on certain conditions (e.g., mouse over, focus).
11. **What is a Value Converter (IValueConverter)?**
    
    - Converts data from one format to another during data binding.
12. **What is the Visual Tree and Logical Tree in WPF?**
    
    - **Logical Tree**: Hierarchy of controls (e.g., for event routing, resource lookup).
    
    - **Visual Tree**: All visual elements (including templates, decorators).

---

### 🔺 **Advanced-Level Questions**
13. **How does Commanding work in WPF?**
    
    - Uses `ICommand` interface to bind actions (like button clicks) to logic in the ViewModel.
14. **What is a Routed Event?**
    
    - Events that travel up or down the visual tree (`Bubbling`, `Tunneling`, `Direct`).
15. **
## How do you handle performance in WPF applications?**
    
    - Use `Virtualizing## StackPanel`, reduce unnecessary bindings, avoid large visual trees, freeze resources.
16. **What is the difference between `UserControl` and `CustomControl`?**
    
    - `UserControl`: Composed of existing controls; good for small reusable components.
    
    - `CustomControl`: Extends base control; styled via templates and suited for reusability with full customization.
17. **Explain the Dispatcher in WPF.**
    
    - Ensures that UI elements are accessed only from the thread that created them (usually the main UI thread).
18. **What is a Template in WPF?**
    
    - Used to change the visual structure of a control. Types include `ControlTemplate` and `DataTemplate`.
19. **How to implement Localization in WPF?**
    
    - Use `.resx` files, `x:Uid`, or localization tools. Bind resources using `DynamicResource` or converters.
20. **What are Attached Properties?**
    
    - A type of dependency property that can be added to other elements (e.g., `Grid.Row`, `Canvas.Left`).
