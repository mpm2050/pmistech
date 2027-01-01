---
url: wpf-p1-0004
title: Dot NET
chapters:
  - WPF
subtitle: 0004. WPF Content & Controls
description: In this post We know about **0004. WPF Content & Controls**
categories:
  - Dot Net WPF
tags:
  - WPF
companies: []
date: 2026-07-27 03:00:00
lastmod: 2026-07-27 03:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

WPF (Windows Presentation Foundation) provides different controls to display information, accept user input, and organize application content.
WPF controls are reusable UI components that support properties, events, data binding, styling, templates, and layouts.
## 1. WPF Control Categories
WPF controls can be classified into the following categories.
| Category | Controls | Purpose |
|---|---|---|
| Content Controls | Button, Label, CheckBox, RadioButton, GroupBox | Display single content |
| Text Controls | TextBox, RichTextBox, PasswordBox, TextBlock | Display and edit text |
| Items Controls | ListBox, ComboBox, ListView, DataGrid | Display collections of data |
| Layout Controls | Grid, StackPanel, WrapPanel, DockPanel | Arrange UI elements |
| Range Controls | Slider, ProgressBar, ScrollBar | Represent values within a range |
| Menu Controls | Menu, MenuItem, ContextMenu | Provide application commands |
| Container Controls | Border, Expander, TabControl, ScrollViewer | Organize and contain content |
## 2. ContentControl
- ContentControl is the base class for controls that display a single piece of content.
- Its content can be text, images, or other UI elements.
- It supports the `Content` property.
Examples:
- Button
- Label
- CheckBox
- RadioButton
- GroupBox
- TabItem
Example:
```xml
<Button Content="Submit"/>
```
Content can also be another UI element:
```xml
<Button>
    <StackPanel Orientation="Horizontal">
        <Image Source="save.png" Width="20"/>
        <TextBlock Text="Save"/>
    </StackPanel>
</Button>
```
## 3. ItemsControl
- ItemsControl displays a collection of items.
- It supports the `Items` and `ItemsSource` properties.
- It uses an ItemsPanel to arrange items.
- It supports DataTemplate for customizing item presentation.
Examples:
- ListBox
- ComboBox
- ListView
- DataGrid
- TreeView
Example:
```xml
<ListBox ItemsSource="{Binding Countries}"/>
```
## 4. Text Controls
| Control | Description |
|---|---|
| TextBox | Allows users to enter and edit text. |
| TextBlock | Displays read-only text. |
| Label | Displays text or other content with access-key support. |
| RichTextBox | Supports formatted text editing. |
| PasswordBox | Accepts password input. |
Example:
```xml
<StackPanel>
    <Label Content="Username"/>
    <TextBox Width="200"/>
    <Label Content="Password"/>
    <PasswordBox Width="200"/>
    <TextBlock Text="Welcome to WPF"/>
</StackPanel>
```
## 5. Selection Controls
| Control | Description |
|---|---|
| CheckBox | Allows multiple independent selections. |
| RadioButton | Allows one selection within a group. |
| ComboBox | Provides a dropdown list. |
| ListBox | Displays a selectable list. |
| ListView | Displays items with customizable views. |
| TreeView | Displays hierarchical data. |
| DataGrid | Displays tabular data. |
Example:
```xml
<StackPanel>
    <CheckBox Content="C#"/>
    <CheckBox Content=".NET"/>
    <RadioButton Content="Male" GroupName="Gender"/>
    <RadioButton Content="Female" GroupName="Gender"/>
    <ComboBox Width="150">
        <ComboBoxItem Content="India"/>
        <ComboBoxItem Content="USA"/>
        <ComboBoxItem Content="UK"/>
    </ComboBox>
</StackPanel>
```
## 6. Range Controls
| Control | Description |
|---|---|
| Slider | Selects a value within a range. |
| ProgressBar | Displays task progress. |
| ScrollBar | Provides scrolling functionality. |
Example:
```xml
<StackPanel>
    <Slider Minimum="0" Maximum="100"
            Value="50"/>
    <ProgressBar Minimum="0" Maximum="100"
                 Value="70" Height="20"/>
</StackPanel>
```
## 7. Container Controls
| Control | Description |
|---|---|
| Border | Adds a border around content. |
| GroupBox | Groups related controls with a header. |
| Expander | Expands and collapses content. |
| TabControl | Organizes content into tabs. |
| ScrollViewer | Provides scrolling functionality. |
| Frame | Hosts navigable content. |
| Window | Represents a WPF application window. |
Example:
```xml
<TabControl>
    <TabItem Header="Home">
        <TextBlock Text="Home Content"/>
    </TabItem>
    <TabItem Header="Settings">
        <TextBlock Text="Settings Content"/>
    </TabItem>
</TabControl>
```
## 8. Content Property vs Items Property
One important WPF interview concept is the difference between `Content` and `Items`.
| Content | Items |
|---|---|
| Holds a single content object. | Holds a collection of objects. |
| Used by ContentControl. | Used by ItemsControl. |
| Example: Button, Label. | Example: ListBox, ComboBox. |
| Uses ContentTemplate. | Uses ItemTemplate. |
Example:
```xml
<!-- ContentControl -->
<Button Content="Save"/>
<!-- ItemsControl -->
<ListBox>
    <ListBoxItem>India</ListBoxItem>
    <ListBoxItem>USA</ListBoxItem>
    <ListBoxItem>UK</ListBoxItem>
</ListBox>
```
## 9. Control vs UserControl vs CustomControl
| Feature | Control | UserControl | CustomControl |
|---|---|---|---|
| Purpose | Base for reusable controls. | Combines existing controls. | Creates fully customizable controls. |
| Implementation | Depends on control type. | XAML + Code-behind. | Usually C# + ControlTemplate. |
| Styling | Depends on implementation. | Can be styled, but internal structure is defined. | Highly customizable. |
| Reusability | Yes | Yes | Yes |
| Example | Button | Login form | Custom calendar control |
### UserControl Example
Create a reusable login component.
**LoginControl.xaml**
```xml
<UserControl x:Class="WpfApp.LoginControl"
             xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
             xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml">
    <StackPanel Margin="10">
        <TextBox Text="Username"/>
        <PasswordBox/>
        <Button Content="Login"/>
    </StackPanel>
</UserControl>
```
Use it in another window:
```xml
<Window
    xmlns:local="clr-namespace:WpfApp">
    <local:LoginControl/>
</Window>
```
## 10. Control Templates vs Data Templates
| ControlTemplate | DataTemplate |
|---|---|
| Defines the visual structure of a control. | Defines how data objects are displayed. |
| Changes the appearance of controls. | Changes the appearance of data items. |
| Used with Button, TextBox, CheckBox, etc. | Used with ListBox, ListView, ContentControl, etc. |
Example – ControlTemplate:
```xml
<Button Content="Submit">
    <Button.Template>
        <ControlTemplate TargetType="Button">
            <Border Background="LightBlue"
                    CornerRadius="10"
                    Padding="10">
                <ContentPresenter/>
            </Border>
        </ControlTemplate>
    </Button.Template>
</Button>
```
Example – DataTemplate:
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
## 11. Important WPF Content & Controls Interview Questions
| No. | Interview Question | Short Answer |
|---|---|---|
| 1 | What is a WPF Control? | A reusable UI component. |
| 2 | What is ContentControl? | A control that displays a single content object. |
| 3 | What is ItemsControl? | A control that displays a collection of items. |
| 4 | Difference between Content and Items? | Content holds one object; Items holds a collection. |
| 5 | What is TextBlock? | Displays read-only text. |
| 6 | Difference between TextBox and TextBlock? | TextBox allows editing; TextBlock displays text. |
| 7 | Difference between ListBox and ComboBox? | ListBox displays a list; ComboBox displays a dropdown. |
| 8 | What is DataGrid? | Displays data in rows and columns. |
| 9 | What is TreeView? | Displays hierarchical data. |
| 10 | What is UserControl? | A reusable combination of existing UI controls. |
| 11 | What is CustomControl? | A control with a customizable implementation and visual structure. |
| 12 | What is ControlTemplate? | Defines the visual appearance of a control. |
| 13 | What is DataTemplate? | Defines how a data object is displayed. |
| 14 | What is ContentPresenter? | Displays the content supplied to a ContentControl. |
| 15 | What is ItemsPresenter? | Hosts the items panel within an ItemsControl template. |
| 16 | What is ItemTemplate? | Defines the appearance of individual collection items. |
| 17 | What is ItemPanel? | Defines the layout panel used to arrange items. |
| 18 | What is Selector? | Base class for controls that allow item selection. |
## 12. Quick Interview Revision
Remember these important concepts:
| Concept | Remember |
|---|---|
| ContentControl | Single content |
| ItemsControl | Collection of items |
| ContentPresenter | Displays content |
| ItemsPresenter | Displays collection layout |
| ItemTemplate | Defines individual item appearance |
| DataTemplate | Defines data presentation |
| ControlTemplate | Defines control appearance |
| UserControl | Reusable UI composition |
| CustomControl | Customizable reusable control |
| Selector | Base class for selection controls |
| ContentProperty | Identifies the default content property of a control |
**Interview Tip:** Focus particularly on `ContentControl vs ItemsControl`, `UserControl vs CustomControl`, `ControlTemplate vs DataTemplate`, and `ContentPresenter vs ItemsPresenter`. These are frequently useful concepts when discussing WPF control architecture.