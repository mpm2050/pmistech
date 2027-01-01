---
url: wpf-p1-0008
title: Dot NET
chapters:
  - WPF
subtitle: 0008. WPF Data Binding
description: In this post We know about **0008. WPF Data Binding**
categories:
  - Dot Net WPF
tags:
  - wpf
companies: []
date: 2026-08-03 09:00:00
lastmod: 2026-08-03 09:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

- Process of Binding Visual element with data value.
- Doing some activity of Visual Element uptodate while underlying data change
# WPF Data Binding (Windows Presentation Foundation)
Data Binding in WPF (Windows Presentation Foundation) is a mechanism that connects UI controls (such as TextBox, Label, ComboBox, DataGrid) to data sources such as properties, objects, collections, or databases.
It allows the UI to automatically display and update data when the underlying data changes.
## 1. Basic Data Binding
Example: Bind a TextBox to a property.
**MainWindow.xaml**
```xml
<Window x:Class="WpfApp.MainWindow"
        xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
        xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
        Title="WPF Data Binding" Height="250" Width="400">
    <StackPanel Margin="20">
        <TextBox Text="{Binding UserName, UpdateSourceTrigger=PropertyChanged}"
                 Width="200"/>
        <TextBlock Text="{Binding UserName}"
                   Margin="0,10,0,0"/>
    </StackPanel>
</Window>
```
**MainWindow.xaml.cs**
```csharp
using System.Windows;
namespace WpfApp
{
    public partial class MainWindow : Window
    {
        public string UserName { get; set; } = "John";
        public MainWindow()
        {
            InitializeComponent();
            DataContext = this;
        }
    }
}
```
## 2. Types of Data Binding
WPF supports four primary binding modes.
| Binding Mode | Description |
|---|---|
| OneWay | Source changes automatically update the target UI. |
| TwoWay | Changes in the source and target are synchronized. |
| OneTime | Binding occurs once when the target is initialized. |
| OneWayToSource | Target changes update the source. |
Example:
```xml
<TextBox Text="{Binding UserName, Mode=TwoWay}" />
```
## 3. Binding with INotifyPropertyChanged
To automatically update the UI when a property changes, implement `INotifyPropertyChanged`.
**ViewModel.cs**
```csharp
using System.ComponentModel;
public class ViewModel : INotifyPropertyChanged
{
    private string _userName;
    public string UserName
    {
        get => _userName;
        set
        {
            _userName = value;
            OnPropertyChanged(nameof(UserName));
        }
    }
    public event PropertyChangedEventHandler PropertyChanged;
    protected void OnPropertyChanged(string propertyName)
    {
        PropertyChanged?.Invoke(
            this,
            new PropertyChangedEventArgs(propertyName));
    }
}
```
**MainWindow.xaml.cs**
```csharp
public MainWindow()
{
    InitializeComponent();
    DataContext = new ViewModel
    {
        UserName = "John"
    };
}
```
## 4. Binding with Collections
WPF supports binding collections using `ObservableCollection<T>`.
**ViewModel.cs**
```csharp
using System.Collections.ObjectModel;
public class ViewModel
{
    public ObservableCollection<string> Countries { get; set; }
    public ViewModel()
    {
        Countries = new ObservableCollection<string>
        {
            "India",
            "USA",
            "UK",
            "Canada"
        };
    }
}
```
**XAML**
```xml
<ListBox ItemsSource="{Binding Countries}" />
```
## 5. Binding with DataGrid
```xml
<DataGrid ItemsSource="{Binding Employees}"
          AutoGenerateColumns="True"
          CanUserAddRows="True"/>
```
## 6. Binding with ElementName
You can bind one UI element to another UI element.
```xml
<StackPanel Margin="20">
    <Slider x:Name="slider"
            Minimum="0"
            Maximum="100"/>
    <TextBlock Text="{Binding ElementName=slider,
                              Path=Value}"
               FontSize="20"/>
</StackPanel>
```
## 7. Binding with RelativeSource
You can bind to a property of a parent control.
```xml
<StackPanel>
    <TextBlock Text="{Binding RelativeSource={RelativeSource
                    AncestorType=Window},
                    Path=Title}"/>
</StackPanel>
```
## 8. WPF Data Binding Architecture
```text
        Model
          |
          |
       ViewModel
          |
          | DataContext
          |
          v
       View (XAML)
          |
          |
      Data Binding
          |
          v
     UI Controls
```
## 9. Important Data Binding Concepts
| Concept | Purpose |
|---|---|
| DataContext | Defines the default data source for bindings. |
| Binding | Connects UI elements to data sources. |
| Path | Specifies the property to bind. |
| Mode | Specifies the direction of data flow. |
| UpdateSourceTrigger | Defines when the source gets updated. |
| INotifyPropertyChanged | Notifies UI when a property changes. |
| ObservableCollection | Notifies UI when collection items are added or removed. |
| RelativeSource | Binds to another element based on its relationship in the visual tree. |
| ElementName | Binds to another named UI element. |
| Converter | Converts values between source and target types. |
### 10. Advantages of WPF Data Binding
1. Reduces code-behind code.
2. Separates UI and business logic.
3. Supports automatic UI updates.
4. Makes MVVM architecture easier to implement.
5. Supports validation and data conversion.
6. Simplifies working with collections and databases.
**Important:** WPF Data Binding is one of the core concepts behind the MVVM (Model-View-ViewModel) design pattern.