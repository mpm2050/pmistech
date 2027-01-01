---
url: wpf-p1-0007
title: Dot NET
chapters:
  - WPF
subtitle: 0007 WPF Dependency properties
description: In this post We know about **0007 WPF Dependency properties**
categories:
  - Dot Net WPF
tags:
  - WPF
companies: []
date: 2026-07-30 18:00:00
lastmod: 2026-07-30 18:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

## 1. What is a Dependency Property?
A Dependency Property is a special type of property provided by WPF. Unlike normal .NET properties, dependency properties support advanced WPF features such as:
- Data Binding
- Animation
- Styles
- Control Templates
- Property Value Inheritance
- Default Values
- Change Notifications
Dependency properties are registered with the WPF property system.
**Example:** `Width`, `Height`, `Background`, `Foreground`, and `FontSize` are dependency properties.
## 2. Normal Property vs Dependency Property
| Normal .NET Property | Dependency Property |
|---|---|
| Defined using a normal property and backing field. | Registered with the WPF property system. |
| Stores its value in an instance field or other storage. | Value is managed by the WPF property system. |
| Does not automatically support WPF binding. | Supports WPF data binding. |
| Does not directly support animation. | Supports animation. |
| Does not support styles automatically. | Supports styles and triggers. |
| No built-in value inheritance. | Supports property value inheritance when configured. |
## 3. How to Create a Dependency Property
A dependency property is created using `DependencyProperty.Register()`.
**Example:**
```csharp
public class EmployeeControl : Control
{
    public static readonly DependencyProperty EmployeeNameProperty =
        DependencyProperty.Register(
            "EmployeeName",
            typeof(string),
            typeof(EmployeeControl),
            new PropertyMetadata("Unknown"));
    public string EmployeeName
    {
        get { return (string)GetValue(EmployeeNameProperty); }
        set { SetValue(EmployeeNameProperty, value); }
    }
}
```
### Explanation
| Component | Description |
|---|---|
| `DependencyProperty` | Represents a registered dependency property. |
| `Register()` | Registers the property with the WPF property system. |
| `EmployeeNameProperty` | Static read-only field identifying the property. |
| `typeof(string)` | Specifies the property data type. |
| `typeof(EmployeeControl)` | Specifies the owner class. |
| `PropertyMetadata` | Defines the default value and optional property-change behavior. |
| `GetValue()` | Retrieves the property value. |
| `SetValue()` | Sets the property value. |
## 4. Dependency Property Value Precedence
WPF can obtain a dependency property's effective value from several sources.
For example, a button's background can be set through a local value, style, or animation.
Common value sources, from higher to lower precedence:
1. Animation and coercion (coercion has the highest precedence).
2. Local value, including a binding or resource reference.
3. Templated parent values.
4. Implicit and explicit styles.
5. Default theme styles.
6. Property value inheritance.
7. Metadata default value.
**Note:** Coercion and animation have special precedence rules. The list above is a simplified overview of common sources.
## 5. Types of Dependency Properties
| Type | Description |
|---|---|
| Standard Dependency Property | A normal registered dependency property. |
| Attached Dependency Property | A property that can be set on objects other than the class that defines it. |
| Read-only Dependency Property | A property that can be read but cannot be set directly by consumers. |
### Attached Dependency Property Example
The `Grid.Row` property is an attached dependency property.
```xml
<Grid>
    <Button Content="Submit"
            Grid.Row="1"
            Grid.Column="2" />
</Grid>
```
The `Grid` class defines these properties, but they can be set on child elements.
## 6. Property Changed Callback
A dependency property can execute a callback when its value changes.
```csharp
public static readonly DependencyProperty AgeProperty =
    DependencyProperty.Register(
        "Age",
        typeof(int),
        typeof(EmployeeControl),
        new PropertyMetadata(0, OnAgeChanged));
public int Age
{
    get => (int)GetValue(AgeProperty);
    set => SetValue(AgeProperty, value);
}
private static void OnAgeChanged(
    DependencyObject d,
    DependencyPropertyChangedEventArgs e)
{
    // Handle property value changes
}
```
The callback receives the old and new values through `DependencyPropertyChangedEventArgs`.
## 7. Advantages of Dependency Properties
1. Supports data binding.
2. Supports animation.
3. Supports styling and control templates.
4. Supports property value inheritance.
5. Supports change notifications through metadata callbacks.
6. Supports attached properties.
7. Provides centralized property value management.
## 8. Interview Questions and Answers
**Q1. What is a Dependency Property in WPF?**
A Dependency Property is a property registered with the WPF property system. It supports features such as data binding, animation, styles, and property value inheritance.
**Q2. Why do we use Dependency Properties?**
We use them to integrate custom control properties with WPF features such as binding, styling, animation, and templates.
**Q3. What is `DependencyProperty.Register()`?**
It registers a dependency property with the WPF property system.
**Q4. What is `DependencyObject`?**
`DependencyObject` is the base class that provides support for dependency properties through methods such as `GetValue()` and `SetValue()`.
**Q5. What is an Attached Property?**
An attached property is a dependency property defined by one class but set on another object. Example: `Grid.Row`.
**Q6. What is the difference between a Dependency Property and an Attached Property?**
A dependency property is registered for use by its owner class. An attached property is designed to be set on other objects, usually to provide additional information or behavior.
**Q7. Can we create a read-only Dependency Property?**
Yes. We can use `DependencyProperty.RegisterReadOnly()` and expose the property without providing a public setter.
**Q8. What is Property Metadata?**
Property metadata defines information about a dependency property, such as its default value, change callback, and other property behavior.

---

### Quick Revision
| Concept | Important Point |
|---|---|
| Dependency Property | WPF property system |
| Registration | `DependencyProperty.Register()` |
| Get value | `GetValue()` |
| Set value | `SetValue()` |
| Base class | `DependencyObject` |
| Attached Property | `Grid.Row`, `Canvas.Left` |
| Read-only Property | `RegisterReadOnly()` |
| Property Change | `PropertyChangedCallback` |
| Metadata | Default value and property behavior |
**Interview Tip:** Understand the difference between normal properties, dependency properties, and attached properties. These are frequently discussed in WPF interviews.