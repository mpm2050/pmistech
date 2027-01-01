---
url: wpf-p1-0013
title: Dot NET
chapters:
  - WPF
subtitle: 0013. WPF Control Templates
description: In this post We know about **0013. WPF Control Templates**
categories:
  - Dot Net
tags:
  - wpf
companies: []
date: 2026-08-10 15:00:00
lastmod: 2026-08-10 15:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

## 1. What are WPF Control Templates?
A ControlTemplate in WPF defines the visual structure and appearance of a control.
It allows developers to completely customize how a control looks without changing its functionality.
For example:
- Change the default Button appearance.
- Create rounded buttons.
- Design custom TextBoxes.
- Create modern CheckBoxes.
- Customize ComboBoxes.
- Create reusable UI themes.
**Important:** ControlTemplate changes the visual appearance of a control, not its underlying behavior.

---

## 2. Why Do We Need Control Templates?
WPF provides default templates for controls.
However, sometimes the default appearance does not meet application requirements.
ControlTemplate helps to:
1. Customize control appearance.
2. Create reusable UI designs.
3. Build modern application themes.
4. Separate UI appearance from control functionality.
5. Maintain consistent application design.
6. Replace the default visual structure of controls.

---

## 3. Basic ControlTemplate Example
Let's create a custom Button with a rounded appearance.
```xml
<Button Content="Submit"
        Width="120"
        Height="40">
    <Button.Template>
        <ControlTemplate TargetType="Button">
            <Border Background="Blue"
                    CornerRadius="10"
                    Padding="10">
                <ContentPresenter
                    HorizontalAlignment="Center"
                    VerticalAlignment="Center"/>
            </Border>
        </ControlTemplate>
    </Button.Template>
</Button>
```
Explanation:
| Element | Description |
|---|---|
| Button | Original WPF control. |
| ControlTemplate | Defines the custom appearance. |
| Border | Creates the background and rounded corners. |
| ContentPresenter | Displays the Button content. |
| CornerRadius | Creates rounded corners. |
| Padding | Defines internal spacing. |

---

## 4. ControlTemplate with Style
Instead of defining templates separately for every control, we can define them inside a Style.
Example:
```xml
<Window.Resources>
    <Style x:Key="PrimaryButton"
           TargetType="Button">
        <Setter Property="Width" Value="120"/>
        <Setter Property="Height" Value="40"/>
        <Setter Property="Foreground" Value="White"/>
        <Setter Property="Template">
            <Setter.Value>
                <ControlTemplate TargetType="Button">
                    <Border Background="Blue"
                            CornerRadius="8"
                            Padding="10">
                        <ContentPresenter
                            HorizontalAlignment="Center"
                            VerticalAlignment="Center"/>
                    </Border>
                </ControlTemplate>
            </Setter.Value>
        </Setter>
    </Style>
</Window.Resources>
<Grid>
    <Button Content="Save"
            Style="{StaticResource PrimaryButton}"/>
</Grid>
```
Advantages:
- Reusable templates.
- Centralized UI design.
- Easy maintenance.
- Consistent control appearance.

---

## 5. ControlTemplate with Triggers
ControlTemplate supports triggers to change the appearance based on control states.
Example: Change Button background when the mouse moves over it.
```xml
<Style TargetType="Button">
    <Setter Property="Template">
        <Setter.Value>
            <ControlTemplate TargetType="Button">
                <Border x:Name="ButtonBorder"
                        Background="Blue"
                        CornerRadius="8"
                        Padding="10">
                    <ContentPresenter
                        HorizontalAlignment="Center"
                        VerticalAlignment="Center"/>
                </Border>
                <ControlTemplate.Triggers>
                    <Trigger Property="IsMouseOver"
                             Value="True">
                        <Setter TargetName="ButtonBorder"
                                Property="Background"
                                Value="Orange"/>
                    </Trigger>
                    <Trigger Property="IsPressed"
                             Value="True">
                        <Setter TargetName="ButtonBorder"
                                Property="Background"
                                Value="Red"/>
                    </Trigger>
                    <Trigger Property="IsEnabled"
                             Value="False">
                        <Setter TargetName="ButtonBorder"
                                Property="Background"
                                Value="Gray"/>
                    </Trigger>
                </ControlTemplate.Triggers>
            </ControlTemplate>
        </Setter.Value>
    </Setter>
</Style>
```
### Common Control States
| Property | Description |
|---|---|
| IsMouseOver | Mouse pointer is over the control. |
| IsPressed | Control is currently pressed. |
| IsEnabled | Control is enabled. |
| IsFocused | Control has keyboard focus. |
| IsKeyboardFocused | Control has keyboard focus directly. |
| IsSelected | Item is selected. |
| IsChecked | CheckBox or RadioButton is checked. |

---

## 6. Important ControlTemplate Elements
| Element | Description |
|---|---|
| ControlTemplate | Defines the visual structure of a control. |
| ContentPresenter | Displays content from a ContentControl. |
| ItemsPresenter | Hosts the items panel of an ItemsControl. |
| Border | Provides background, border, and rounded corners. |
| Grid | Organizes visual elements into rows and columns. |
| VisualStateManager | Manages visual states and transitions. |
| Trigger | Changes properties based on conditions. |
| Storyboard | Defines animations. |
### ContentPresenter vs ItemsPresenter
This is an important interview question.
| ContentPresenter | ItemsPresenter |
|---|---|
| Displays a single content object. | Hosts a collection of items. |
| Used in ContentControl templates. | Used in ItemsControl templates. |
| Example: Button. | Example: ListBox. |
| Displays Content. | Displays Items. |

---

## 7. ControlTemplate vs DataTemplate
One of the most important WPF interview questions.
| Feature | ControlTemplate | DataTemplate |
|---|---|---|
| Purpose | Defines control appearance. | Defines data presentation. |
| Used For | UI controls. | Data objects. |
| Changes | Visual structure of a control. | How data is displayed. |
| Target | Control type. | Data type or data item. |
| Example | Custom Button. | Employee information display. |
| Main Element | ContentPresenter / ItemsPresenter | Data-bound UI elements |
### ControlTemplate Example
```xml
<Button Content="Submit">
    <Button.Template>
        <ControlTemplate TargetType="Button">
            <Border Background="Green"
                    CornerRadius="10">
                <ContentPresenter
                    HorizontalAlignment="Center"
                    VerticalAlignment="Center"/>
            </Border>
        </ControlTemplate>
    </Button.Template>
</Button>
```
### DataTemplate Example
```xml
<ListBox ItemsSource="{Binding Employees}">
    <ListBox.ItemTemplate>
        <DataTemplate>
            <StackPanel Orientation="Horizontal">
                <TextBlock Text="{Binding Name}"/>
                <TextBlock Text="{Binding Department}"
                           Margin="10,0,0,0"/>
            </StackPanel>
        </DataTemplate>
    </ListBox.ItemTemplate>
</ListBox>
```

---

## 8. ControlTemplate vs Style
| Feature | Style | ControlTemplate |
|---|---|---|
| Purpose | Sets control properties. | Defines control visual structure. |
| Customization | Property-level customization. | Complete visual customization. |
| Setters | Yes | No direct Style Setter mechanism inside the template. |
| Triggers | Yes | Yes |
| Reusability | Yes | Yes |
| Example | Button background and font size. | Rounded Button with custom layout. |
**Important:** A Style can contain a ControlTemplate through the `Template` property.

---

## 9. VisualStateManager
VisualStateManager manages different visual states of a control.
It is commonly used to create state-based animations and transitions.
Examples:
- Normal
- MouseOver
- Pressed
- Disabled
- Focused
- Selected
Example:
```xml
<Button Content="Submit">
    <Button.Template>
        <ControlTemplate TargetType="Button">
            <Border x:Name="ButtonBorder"
                    Background="Blue"
                    CornerRadius="8"
                    Padding="10">
                <VisualStateManager.VisualStateGroups>
                    <VisualStateGroup x:Name="CommonStates">
                        <VisualState x:Name="Normal"/>
                        <VisualState x:Name="MouseOver">
                            <Storyboard>
                                <ColorAnimation
                                    Storyboard.TargetName="ButtonBorder"
                                    Storyboard.TargetProperty="(Border.Background).(SolidColorBrush.Color)"
                                    To="Orange"
                                    Duration="0:0:0.2"/>
                            </Storyboard>
                        </VisualState>
                        <VisualState x:Name="Pressed"/>
                        <VisualState x:Name="Disabled"/>
                    </VisualStateGroup>
                </VisualStateManager.VisualStateGroups>
                <ContentPresenter
                    HorizontalAlignment="Center"
                    VerticalAlignment="Center"/>
            </Border>
        </ControlTemplate>
    </Button.Template>
</Button>
```

---

## 10. Custom Control vs UserControl vs ControlTemplate
| Feature | UserControl | CustomControl | ControlTemplate |
|---|---|---|---|
| Purpose | Combines existing controls. | Creates reusable custom controls. | Defines control appearance. |
| Implementation | XAML + Code-behind | Usually C# + XAML template | XAML |
| Reusability | Yes | Yes | Yes |
| Visual Customization | Limited by its internal structure | Highly customizable | Complete visual customization |
| Example | Login form | Custom Calendar | Rounded Button |

---

## 11. Important WPF ControlTemplate Interview Questions
| No. | Interview Question | Short Answer |
|---|---|---|
| 1 | What is ControlTemplate? | Defines the visual structure of a control. |
| 2 | Why do we need ControlTemplate? | To customize the appearance of controls. |
| 3 | Does ControlTemplate change control functionality? | No, it primarily changes visual structure. |
| 4 | What is ContentPresenter? | Displays content supplied to a ContentControl. |
| 5 | What is ItemsPresenter? | Hosts the items panel in an ItemsControl template. |
| 6 | What is TemplateBinding? | Binds a template property to a property of the templated control. |
| 7 | What is TemplatedParent? | Refers to the control using the current template. |
| 8 | What is VisualStateManager? | Manages visual states and transitions. |
| 9 | Can ControlTemplate contain triggers? | Yes. |
| 10 | Can ControlTemplate contain animations? | Yes. |
| 11 | What is the difference between ControlTemplate and DataTemplate? | ControlTemplate defines control appearance; DataTemplate defines data presentation. |
| 12 | What is the difference between Style and ControlTemplate? | Style sets properties; ControlTemplate defines visual structure. |
| 13 | Can we define ControlTemplate inside a Style? | Yes, using the Template property. |
| 14 | What is TargetType in ControlTemplate? | Specifies the control type the template is designed for. |
| 15 | What happens if ContentPresenter is missing? | Content may not be displayed by the custom template. |
| 16 | What happens if ItemsPresenter is missing? | Items may not be displayed by the custom ItemsControl template. |
| 17 | What is TemplateBinding? | A lightweight binding mechanism for template properties. |
| 18 | Can we create a custom Button using ControlTemplate? | Yes. |

---

## 12. Quick Interview Revision
| Concept | Remember |
|---|---|
| ControlTemplate | Control Visual Structure |
| DataTemplate | Data Presentation |
| ContentPresenter | Displays Single Content |
| ItemsPresenter | Hosts Collection Layout |
| TemplateBinding | Binds Templated Control Properties |
| TemplatedParent | Control Using the Template |
| VisualStateManager | Visual State Management |
| Storyboard | Animation Definition |
| Trigger | Conditional Visual Changes |
| BasedOn | Style Inheritance |
| UserControl | Reusable UI Composition |
| CustomControl | Reusable Custom UI Control |
### Most Important Interview Topics
Focus on these eight concepts:
1. What is ControlTemplate?
2. ControlTemplate vs DataTemplate.
3. ControlTemplate vs Style.
4. ContentPresenter vs ItemsPresenter.
5. TemplateBinding vs Binding.
6. TemplatedParent.
7. VisualStateManager.
8. Triggers and animations inside ControlTemplate.
**Interview Tip:** A common practical interview question is: *How do you customize the default WPF Button without changing its functionality?*
Answer: Create a custom ControlTemplate, use Border and ContentPresenter to define its visual structure, and use triggers or VisualStateManager to handle states such as MouseOver, Pressed, and Disabled.