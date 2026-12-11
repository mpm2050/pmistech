---
url: wpf-p1-0012
title: WPF
subtitle: "0012. WPF Styles"
date: 2026-12-04 18:10:36
description: ""
chapters:
  - WPF
categories:
  - Dot Net
tags:
  - wpf
---

## 1. What are WPF Styles?

WPF Styles are used to define reusable property settings for UI controls.

Styles help maintain a consistent appearance across an application and reduce repetitive XAML code.

Examples:
- Button background and foreground.
- TextBox font size and border.
- Label font family.
- Control margin and padding.
- Control alignment.

**Main advantages:**
1. Code reusability.
2. Consistent UI design.
3. Easy maintenance.
4. Centralized formatting.
5. Supports triggers and property changes.
6. Supports application-wide themes.

---

## 2. Types of WPF Styles

WPF supports two primary types of styles.

| Style Type | Description |
|---|---|
| Implicit Style | Automatically applies to controls of the specified TargetType within its resource scope. |
| Explicit Style | Applied manually using the Style property. |

### 2.1 Explicit Style

- Requires a resource key.
- Applied using `StaticResource` or `DynamicResource`.
- Can be selectively applied to controls.

Example:

```xml
<Window.Resources>

    <Style x:Key="PrimaryButton"
           TargetType="Button">

        <Setter Property="Background"
                Value="Blue"/>

        <Setter Property="Foreground"
                Value="White"/>

        <Setter Property="FontSize"
                Value="16"/>

        <Setter Property="Padding"
                Value="10"/>

    </Style>

</Window.Resources>

<Grid>
    <Button Content="Save"
            Style="{StaticResource PrimaryButton}"/>

    <Button Content="Cancel"
            Style="{StaticResource PrimaryButton}"/>
</Grid>
```

Both buttons use the same style.

### 2.2 Implicit Style

- Does not require an explicit resource key.
- Automatically applies to matching controls.
- Uses `TargetType` as the implicit resource key.

Example:

```xml
<Window.Resources>

    <Style TargetType="Button">

        <Setter Property="Background"
                Value="Green"/>

        <Setter Property="Foreground"
                Value="White"/>

        <Setter Property="FontSize"
                Value="16"/>

    </Style>

</Window.Resources>

<Grid>
    <Button Content="Save"/>
    <Button Content="Edit"/>
    <Button Content="Delete"/>
</Grid>
```

All Buttons within the resource scope automatically receive the style.

---

## 3. Style Setters

A Setter defines a property value inside a Style.

Syntax:

```xml
<Setter Property="PropertyName"
        Value="PropertyValue"/>
```

Example:

```xml
<Style TargetType="TextBox">

    <Setter Property="Width" Value="200"/>
    <Setter Property="Height" Value="35"/>
    <Setter Property="FontSize" Value="14"/>
    <Setter Property="Margin" Value="5"/>
    <Setter Property="Padding" Value="8"/>

</Style>
```

Common Setter properties:

| Property | Description |
|---|---|
| Background | Control background color. |
| Foreground | Text color. |
| FontSize | Text size. |
| FontWeight | Text thickness. |
| FontFamily | Font type. |
| Width | Control width. |
| Height | Control height. |
| Margin | Outer spacing. |
| Padding | Inner spacing. |
| BorderBrush | Border color. |
| BorderThickness | Border thickness. |
| HorizontalAlignment | Horizontal positioning. |
| VerticalAlignment | Vertical positioning. |

---

## 4. Style Inheritance (BasedOn)

WPF supports style inheritance using the `BasedOn` property.

It allows one style to inherit property settings from another style.

Example:

```xml
<Window.Resources>

    <!-- Base Style -->
    <Style x:Key="BaseButton"
           TargetType="Button">

        <Setter Property="FontSize" Value="16"/>
        <Setter Property="Padding" Value="10"/>
        <Setter Property="Foreground" Value="White"/>

    </Style>

    <!-- Primary Button -->
    <Style x:Key="PrimaryButton"
           TargetType="Button"
           BasedOn="{StaticResource BaseButton}">

        <Setter Property="Background" Value="Blue"/>

    </Style>

    <!-- Danger Button -->
    <Style x:Key="DangerButton"
           TargetType="Button"
           BasedOn="{StaticResource BaseButton}">

        <Setter Property="Background" Value="Red"/>

    </Style>

</Window.Resources>
```

Usage:

```xml
<Button Content="Save"
        Style="{StaticResource PrimaryButton}"/>

<Button Content="Delete"
        Style="{StaticResource DangerButton}"/>
```

Both styles inherit the base properties.

---

## 5. Style Triggers

Triggers allow styles to change control properties based on conditions or events.

WPF provides different types of triggers.

| Trigger | Description |
|---|---|
| Property Trigger | Changes properties when another property has a specified value. |
| DataTrigger | Changes properties based on a bound data value. |
| MultiTrigger | Applies when multiple property conditions are satisfied. |
| MultiDataTrigger | Applies when multiple data-binding conditions are satisfied. |
| EventTrigger | Starts actions when an event occurs. |

### 5.1 Property Trigger

Example: Change Button background when the mouse moves over it.

```xml
<Style TargetType="Button">

    <Setter Property="Background"
            Value="Blue"/>

    <Setter Property="Foreground"
            Value="White"/>

    <Style.Triggers>

        <Trigger Property="IsMouseOver"
                 Value="True">

            <Setter Property="Background"
                    Value="Orange"/>

        </Trigger>

    </Style.Triggers>

</Style>
```

### 5.2 DataTrigger

Changes the appearance based on a data-bound property.

```xml
<Style TargetType="TextBlock">

    <Setter Property="Foreground"
            Value="Black"/>

    <Style.Triggers>

        <DataTrigger Binding="{Binding Status}"
                     Value="Active">

            <Setter Property="Foreground"
                    Value="Green"/>

        </DataTrigger>

    </Style.Triggers>

</Style>
```

### 5.3 MultiTrigger

Applies a style when multiple conditions are satisfied.

```xml
<Style TargetType="Button">

    <Style.Triggers>

        <MultiTrigger>

            <MultiTrigger.Conditions>

                <Condition Property="IsMouseOver"
                           Value="True"/>

                <Condition Property="IsEnabled"
                           Value="True"/>

            </MultiTrigger.Conditions>

            <Setter Property="Background"
                    Value="Green"/>

        </MultiTrigger>

    </Style.Triggers>

</Style>
```

### 5.4 MultiDataTrigger

Applies when multiple data-bound conditions are satisfied.

```xml
<Style TargetType="TextBlock">

    <Style.Triggers>

        <MultiDataTrigger>

            <MultiDataTrigger.Conditions>

                <Condition Binding="{Binding Status}"
                           Value="Active"/>

                <Condition Binding="{Binding Role}"
                           Value="Admin"/>

            </MultiDataTrigger.Conditions>

            <Setter Property="Foreground"
                    Value="Green"/>

        </MultiDataTrigger>

    </Style.Triggers>

</Style>
```

### 5.5 EventTrigger

Executes an animation or action when an event occurs.

```xml
<Button Content="Click Me">

    <Button.Triggers>

        <EventTrigger RoutedEvent="Button.Loaded">

            <BeginStoryboard>

                <Storyboard>

                    <DoubleAnimation
                        Storyboard.TargetProperty="Opacity"
                        From="0"
                        To="1"
                        Duration="0:0:2"/>

                </Storyboard>

            </BeginStoryboard>

        </EventTrigger>

    </Button.Triggers>

</Button>
```

---

## 6. Application-Level Styles

Application-level styles are defined in `App.xaml`.

They can be reused across multiple windows.

**App.xaml**

```xml
<Application.Resources>

    <Style TargetType="Button">

        <Setter Property="Background"
                Value="DarkBlue"/>

        <Setter Property="Foreground"
                Value="White"/>

        <Setter Property="FontSize"
                Value="14"/>

        <Setter Property="Padding"
                Value="10"/>

    </Style>

</Application.Resources>
```

All applicable Button controls across the application receive this implicit style unless overridden.

---

## 7. External Style ResourceDictionary

For larger applications, styles can be maintained in separate XAML files.

Project structure:

```text
WpfApplication
│
├── App.xaml
├── MainWindow.xaml
│
└── Resources
    ├── ButtonStyles.xaml
    ├── TextBoxStyles.xaml
    └── CommonStyles.xaml
```

**ButtonStyles.xaml**

```xml
<ResourceDictionary
    xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
    xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml">

    <Style TargetType="Button">

        <Setter Property="Background"
                Value="Blue"/>

        <Setter Property="Foreground"
                Value="White"/>

        <Setter Property="Padding"
                Value="10"/>

    </Style>

</ResourceDictionary>
```

**App.xaml**

```xml
<Application.Resources>

    <ResourceDictionary>

        <ResourceDictionary.MergedDictionaries>

            <ResourceDictionary
                Source="Resources/ButtonStyles.xaml"/>

            <ResourceDictionary
                Source="Resources/TextBoxStyles.xaml"/>

        </ResourceDictionary.MergedDictionaries>

    </ResourceDictionary>

</Application.Resources>
```

---

## 8. Style vs ControlTemplate vs DataTemplate

This is an important WPF interview topic.

| Feature | Style | ControlTemplate | DataTemplate |
|---|---|---|---|
| Purpose | Defines property settings | Defines control appearance | Defines data presentation |
| Main Usage | Formatting controls | Customizing controls | Displaying data objects |
| Reusability | Yes | Yes | Yes |
| Property Setters | Yes | Not directly; defines visual elements | Not directly; defines visual elements |
| Example | Button background | Custom Button design | Employee information display |

### Style Example

```xml
<Style TargetType="Button">
    <Setter Property="Background"
            Value="Blue"/>
</Style>
```

### ControlTemplate Example

```xml
<ControlTemplate TargetType="Button">

    <Border Background="Blue"
            CornerRadius="10"
            Padding="10">

        <ContentPresenter
            HorizontalAlignment="Center"
            VerticalAlignment="Center"/>

    </Border>

</ControlTemplate>
```

### DataTemplate Example

```xml
<ListBox ItemsSource="{Binding Employees}">

    <ListBox.ItemTemplate>

        <DataTemplate>

            <StackPanel Orientation="Horizontal">

                <TextBlock Text="{Binding Name}"/>

                <TextBlock Text="{Binding Age}"
                           Margin="10,0,0,0"/>

            </StackPanel>

        </DataTemplate>

    </ListBox.ItemTemplate>

</ListBox>
```

---

## 9. Style vs Resource

| Feature | Style | Resource |
|---|---|---|
| Purpose | Defines reusable control property settings | Stores reusable objects |
| Scope | Element, Window, Application | Element, Window, Application |
| Contains | Setters and Triggers | Brushes, Colors, Styles, Templates, Objects |
| Reusability | Yes | Yes |
| Example | Button Style | SolidColorBrush |

**Important:** A Style is itself a resource in WPF.

---

## 10. Important WPF Style Interview Questions

| No. | Interview Question | Short Answer |
|---|---|---|
| 1 | What is a WPF Style? | A reusable collection of property settings for controls. |
| 2 | What are the types of WPF Styles? | Implicit and Explicit styles. |
| 3 | What is an Explicit Style? | A style applied using a resource key. |
| 4 | What is an Implicit Style? | A style automatically applied based on TargetType. |
| 5 | What is TargetType? | Specifies the control type to which a style applies. |
| 6 | What is Setter? | Defines a property value inside a style. |
| 7 | What is BasedOn? | Allows one style to inherit from another style. |
| 8 | What are Style Triggers? | Change properties based on conditions or events. |
| 9 | What is Property Trigger? | Applies changes based on a dependency property value. |
| 10 | What is DataTrigger? | Applies changes based on a bound data value. |
| 11 | What is MultiTrigger? | Applies changes when multiple property conditions match. |
| 12 | What is MultiDataTrigger? | Applies changes when multiple data conditions match. |
| 13 | What is EventTrigger? | Starts actions when an event occurs. |
| 14 | Can styles be defined in App.xaml? | Yes. |
| 15 | Can styles be stored externally? | Yes, using ResourceDictionary. |
| 16 | Can a Style inherit another Style? | Yes, using BasedOn. |
| 17 | Can we apply multiple styles directly to one control? | A control has one Style property, but styles can be combined through BasedOn. |
| 18 | What happens when an implicit style is defined? | Matching controls within its resource scope automatically receive it. |
| 19 | What is the difference between Style and ControlTemplate? | Style sets properties; ControlTemplate defines visual structure. |
| 20 | Can a Style contain Triggers? | Yes. |

---

## 11. Quick Interview Revision

| Concept | Remember |
|---|---|
| Style | Reusable Property Settings |
| Explicit Style | Resource Key |
| Implicit Style | Automatic Application |
| TargetType | Control Type |
| Setter | Property Value |
| BasedOn | Style Inheritance |
| Trigger | Conditional Property Changes |
| Property Trigger | Dependency Property Condition |
| DataTrigger | Data Binding Condition |
| MultiTrigger | Multiple Property Conditions |
| MultiDataTrigger | Multiple Data Conditions |
| EventTrigger | Event-Based Action |
| App.xaml | Application-Level Styles |
| ResourceDictionary | External Style Storage |

### Most Important Interview Topics

Focus on these eight concepts:

1. Explicit Style vs Implicit Style.
2. Setter and TargetType.
3. BasedOn – Style Inheritance.
4. Property Trigger vs DataTrigger.
5. MultiTrigger vs MultiDataTrigger.
6. EventTrigger.
7. Application-Level Styles.
8. Style vs ControlTemplate vs DataTemplate.

**Interview Tip:** A common practical question is: *How do you create a common button design and apply it throughout a WPF application?*

Answer: Create an implicit Style in App.xaml or an external ResourceDictionary with the Button TargetType and required Setters. All matching buttons within that resource scope will automatically use the style.