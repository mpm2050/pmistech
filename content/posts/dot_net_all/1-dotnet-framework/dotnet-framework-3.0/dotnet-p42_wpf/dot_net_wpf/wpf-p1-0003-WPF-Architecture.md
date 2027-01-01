---
url: wpf-p1-0003
title: Dot NET
chapters:
  - WPF
subtitle: 0003. WPF Architecture
description: In this post We know about **0003. WPF Architecture**
categories:
  - Dot Net WPF
tags:
  - wpf
companies: []
date: 2026-07-19 21:00:00
lastmod: 2026-07-19 21:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

WPF (Windows Presentation Foundation) is a UI framework developed by Microsoft for building Windows desktop applications.
WPF uses **XAML, .NET, DirectX, and a retained-mode graphics system** to build rich desktop applications.
## 1. WPF Architecture Overview
WPF architecture consists of several important components.
```goat
              WPF Application
                     |
          +----------+----------+
          |                     |
        XAML                 C# Code
          |                     |
          +----------+----------+
                     |
                WPF Framework
                     |
        +------------+------------+
        |            |            |
    Controls      Layout       Data Binding
        |            |            |
        +------------+------------+
                     |
              PresentationCore
                     |
              PresentationNative
                     |
              milcore (Unmanaged)
                     |
                  DirectX
                     |
                  Graphics
```
## 2. Main Components of WPF Architecture
| Component | Description |
|---|---|
| PresentationFramework | Provides high-level WPF features such as controls, data binding, styles, and layouts. |
| PresentationCore | Provides core WPF functionality, including visual elements, input, and media integration. |
| WindowsBase | Provides foundational classes such as DependencyObject, DispatcherObject, and Freezable. |
| milcore | Unmanaged rendering component that communicates with DirectX. |
| DirectX | Handles hardware-accelerated graphics rendering. |
| CLR | Common Language Runtime executes managed .NET code. |
## 3. WPF Architecture Layers
### Layer 1: Application Layer
This is where developers build WPF applications.
Main components:
- XAML
- C#
- Windows
- UserControls
- CustomControls
Example:
```xml
<Window x:Class="WpfApp.MainWindow"
        xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
        xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
        Title="My Application">
    <Grid>
        <Button Content="Click Me"/>
    </Grid>
</Window>
```
### Layer 2: PresentationFramework
Provides high-level UI functionality.
Important features:
- Controls
- Layout
- Data Binding
- Styles
- Templates
- Resources
- Animation
- Navigation
### Layer 3: PresentationCore
Provides core presentation functionality.
Important features:
- Visual system
- Input processing
- Media integration
- Rendering support
- Visual elements
### Layer 4: WindowsBase
Provides fundamental infrastructure for WPF.
Important classes:
| Class | Purpose |
|---|---|
| DispatcherObject | Provides dispatcher-related functionality. |
| DependencyObject | Supports dependency properties. |
| DependencyProperty | Defines dependency properties. |
| Freezable | Supports immutable and shareable objects. |
| Dispatcher | Manages UI-thread work. |
### Layer 5: milcore and DirectX
- milcore is an unmanaged graphics integration component.
- It handles communication between WPF and the underlying graphics system.
- DirectX provides graphics rendering.
- Supports hardware acceleration where available.

---

## 4. Important WPF Architecture Concepts
### 4.1 XAML
XAML stands for Extensible Application Markup Language.
- Used to define UI elements.
- Separates UI design from application logic.
- Works with C# or other .NET languages.
Example:
```xml
<Button Content="Submit"
        Width="100"
        Height="40"/>
```
### 4.2 Dependency Properties
Dependency Properties are a special property system in WPF.
Features:
- Supports data binding.
- Supports animation.
- Supports styles.
- Supports property value inheritance.
- Supports default values and value precedence.
Example:
```csharp
public static readonly DependencyProperty
    UserNameProperty =
    DependencyProperty.Register(
        "UserName",
        typeof(string),
        typeof(MyControl),
        new PropertyMetadata("Guest"));
```
### 4.3 Routed Events
Routed Events allow events to travel through the WPF element tree.
Three types:
| Type | Description |
|---|---|
| Direct | Event is handled by the source element. |
| Bubbling | Event travels from the source element up to its parent elements. |
| Tunneling | Event travels from the root element down to the source element. |
Example:
```xml
<StackPanel Button.Click="Button_Click">
    <Button Content="Click Me"/>
</StackPanel>
```
### 4.4 Logical Tree and Visual Tree
WPF maintains two important element trees.
| Logical Tree | Visual Tree |
|---|---|
| Represents the logical structure of the UI. | Represents the visual structure of the UI. |
| Contains logical elements. | Contains visual rendering elements. |
| Used for logical relationships and resource lookup. | Used for rendering, hit testing, and visual operations. |
| Generally simpler. | Generally more detailed. |
Example:
```text
Window
  |
  Grid
  |
  Button
```
The visual tree may contain additional elements such as Border, ContentPresenter, and other template-generated visuals.
### 4.5 Dispatcher
- WPF UI elements are generally associated with the UI thread.
- Dispatcher manages work on that thread.
- Background threads should not directly update UI elements.
- Dispatcher can execute operations on the UI thread.
Example:
```csharp
Application.Current.Dispatcher.Invoke(() =>
{
    MyTextBlock.Text = "Updated";
});
```
### 4.6 Data Binding
Data Binding connects UI controls to data sources.
Important binding modes:
- OneWay
- TwoWay
- OneTime
- OneWayToSource
Example:
```xml
<TextBox Text="{Binding UserName, Mode=TwoWay}"/>
```

---

## 5. WPF vs Windows Forms Architecture
| Feature | WPF | Windows Forms |
|---|---|---|
| UI Design | XAML | C# Designer |
| Rendering | DirectX-based rendering architecture | Primarily Windows GDI/GDI+ |
| Data Binding | Advanced binding system | Basic data binding |
| Graphics | Vector-based graphics support | Primarily traditional drawing |
| Styling | Styles and Templates | Limited styling |
| Animation | Built-in animation support | Limited built-in support |
| UI Separation | Supports MVVM | Commonly uses code-behind |
| Resolution | Supports DPI-aware layouts | Requires additional DPI considerations |

---

## 6. WPF Application Execution Flow
The general execution flow:
```text
Application Starts
       |
       v
App.xaml
       |
       v
App.xaml.cs
       |
       v
StartupUri
       |
       v
MainWindow.xaml
       |
       v
InitializeComponent()
       |
       v
Load XAML Elements
       |
       v
Create UI Elements
       |
       v
Measure and Arrange
       |
       v
Render UI
       |
       v
User Interaction
       |
       v
Event Handling / Data Binding
```
## 7. Important WPF Architecture Namespaces
| Namespace | Purpose |
|---|---|
| System.Windows | Core WPF functionality. |
| System.Windows.Controls | UI controls. |
| System.Windows.Data | Data binding. |
| System.Windows.Media | Graphics and media. |
| System.Windows.Input | Keyboard, mouse, and input. |
| System.Windows.Threading | Dispatcher and threading. |
| System.Windows.Documents | Document-related functionality. |
| System.Windows.Shapes | Geometric shapes. |
| System.Windows.Animation | Animation functionality. |
## 8. Common WPF Architecture Interview Questions
| No. | Interview Question | Short Answer |
|---|---|---|
| 1 | What is WPF? | Microsoft's framework for Windows desktop applications. |
| 2 | What is WPF architecture? | A layered architecture for UI, presentation, and graphics rendering. |
| 3 | What is XAML? | XML-based markup language for defining UI. |
| 4 | What is PresentationFramework? | Provides high-level UI functionality. |
| 5 | What is PresentationCore? | Provides core presentation functionality. |
| 6 | What is WindowsBase? | Provides fundamental WPF infrastructure. |
| 7 | What is milcore? | Unmanaged component responsible for graphics integration. |
| 8 | What is DirectX? | Graphics technology used by WPF rendering. |
| 9 | What is CLR? | Runtime environment for managed .NET applications. |
| 10 | What is DependencyProperty? | Special property system supporting binding, styling, and animation. |
| 11 | What are Routed Events? | Events that travel through the element tree. |
| 12 | What is Dispatcher? | Manages operations on the UI thread. |
| 13 | What is Visual Tree? | Represents the visual structure of UI elements. |
| 14 | What is Logical Tree? | Represents the logical structure of UI elements. |
| 15 | What is MVVM? | Model-View-ViewModel design pattern. |
| 16 | What is hardware acceleration? | Uses GPU capabilities to accelerate graphics rendering. |
| 17 | What is BAML? | Binary representation of compiled XAML. |
| 18 | What is InitializeComponent()? | Loads and initializes the XAML-defined UI. |

---

## 9. Quick Interview Revision
Remember these important WPF architecture concepts:
| Concept | Remember |
|---|---|
| XAML | UI Definition |
| CLR | Executes .NET Code |
| PresentationFramework | High-Level UI |
| PresentationCore | Core Presentation |
| WindowsBase | Foundation |
| milcore | Graphics Integration |
| DirectX | Graphics Rendering |
| DependencyProperty | Advanced Property System |
| Routed Events | Event Propagation |
| Dispatcher | UI Thread Management |
| Logical Tree | Logical Structure |
| Visual Tree | Visual Structure |
| BAML | Compiled XAML |
| MVVM | Application Architecture Pattern |
### Most Important Interview Topics
Focus on these 8 topics:
1. WPF Architecture Layers.
2. PresentationFramework vs PresentationCore vs WindowsBase.
3. Logical Tree vs Visual Tree.
4. Dependency Properties vs CLR Properties.
5. Routed Events – Bubbling, Tunneling, Direct.
6. Dispatcher and UI Thread.
7. XAML and BAML.
8. WPF Rendering and DirectX.
**Interview Tip:** Understand the relationship between XAML, PresentationFramework, PresentationCore, WindowsBase, milcore, and DirectX. This is the foundation for explaining WPF architecture in technical interviews.