---
url: dot_net_asp-p1-0090
title: Dot Net ASP.Net
chapters:
  - ASP.Net
subtitle: 0001 **User Controls** and **Custom Controls**
description: In this post We know about **0001 **User Controls** and **Custom Controls****
categories:
  - Agile
tags:
  - Agile
companies: []
date: 2007-05-17 09:00:00
lastmod: 2007-05-17 09:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

In ASP.NET, both **User Controls** and **Custom Controls** are used to 
CREATE  reusable UI components, but they differ significantly in terms of **complexity, flexibility, and reusability**. Here's a clear comparison to help you understand when to use each:---
## 🧩 User Controls (`.ascx`)
### ✅ Characteristics:
- **Easy to create**: Built like a mini ASPX page with markup and code-behind.
- **Tightly coupled**: UI and logic are closely tied together.
- **Visual designer support**: You can design them visually in Visual Studio.
- **Limited reusability**: Typically used within the same web application.
- **Loaded at runtime**: Not compiled into a DLL.
- **Not in toolbox**: Must be manually registered and added to pages.
### 📦 Use When:
- You need a quick, reusable UI component within a single project.
- You want to encapsulate a piece of UI logic (e.g., a login form, contact form).
- You prefer drag-and-drop design with minimal coding.

---

## 🛠️ Custom Controls (`.dll`)
### ✅ Characteristics:
- **Harder to create**: Written entirely in code (C# or VB.NET).
- **Loosely coupled**: UI is generated via code, allowing more flexibility.
- **No visual designer**: UI is rendered programmatically.
- **Highly reusable**: Can be used across multiple projects and applications.
- **Compiled into DLLs**: Easy to distribute and version.
- **Toolbox support**: Can be added to Visual Studio toolbox.
### 📦 Use When:
- You need a reusable control across multiple applications.
- You want to extend or customize existing ASP.NET controls.
- You require full control over rendering, behavior, or theming.

---

## 🔍 Summary Table
| Feature         | User Control (`.ascx`)     | Custom Control (`.dll`)            |
| --------------- | -------------------------- | ---------------------------------- |
| Creation        | Easy (drag-and-drop)       | Complex (code-based)               |
| UI Design       | Visual Designer            | Code-only                          |
| Reusability     | Within same project        | Across multiple projects           |
| Compilation     | Runtime                    | Compiled into DLL                  |
| Toolbox Support | ❌ No                       | ✅ Yes                              |
| Flexibility     | Limited                    | High                               |
| Ideal For       | Static layout, quick reuse | Dynamic layout, full customization |---
### 🧠 Pro Tip:
Use **User Controls** for rapid development within a single app, and **Custom Controls** when building a library of reusable components for enterprise-level or multi-project use.
Would you like a working example of each to see the difference in code?
Great question, Pitchaimuthu! Let's walk through **how to 
CREATE  and use User Controls (`.ascx`) in ASP.NET Web Forms (`.aspx`)** — still important in legacy projects.

---

## 🧱 What Is a User Control (`.ascx`)?
A **User Control** is a reusable UI component (like a mini `.aspx` page) that can be used across multiple pages in a Web Forms application.
- File extension: `.ascx`
- Can contain markup + code-behind
- Think of it like a partial view in MVC---
## ✅ Step-by-Step Guide
### 🔹 Step 1: 
CREATE  a User Control
In Visual Studio:
- Right-click project → Add → **Web User Control**
- Name it `MyUserControl.ascx`
#### 📄 `MyUserControl.ascx`
```aspx
<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="MyUserControl.ascx.cs" Inherits="MyApp.MyUserControl" %>
<asp:Label ID="lblMessage" runat="server" 
Text="Hello from User Control!" />
<asp:Button ID="btnClick" runat="server" 
Text="Click Me" OnClick="btnClick_Click" />
```
#### 📄 `MyUserControl.ascx.cs`
```csharp
public partial class MyUserControl : System.Web.UI.UserControl
{
    protected void btnClick_Click(object sender, EventArgs e)
    {
        lblMessage.Text = "Button clicked at " + DateTime.Now;
    }
    public string Message
    {
        get => lblMessage.Text;
        set => lblMessage.Text = value;
    }
}
```
---
### 🔹 Step 2: Register and Use in `.aspx` Page
#### 📄 `Default.aspx`
```aspx
<%@ Register Src="~/MyUserControl.ascx" TagName="MyUC" TagPrefix="uc" %>
<!DOCTYPE html>
<html>
<head><title>Using User Control</title></head>
<body>
    <form id="form1" runat="server">
        <uc:MyUC ID="MyUserControl1" runat="server" />
    </form>
</body>
</html>
```
---
### 🔹 Step 3: Access Properties/Methods from Code-Behind
#### 📄 `Default.aspx.cs`
```csharp
protected void Page_Load(object sender, EventArgs e)
{
    if (!IsPostBack)
    {
        MyUserControl1.Message = "Set by the page!";
    }
}
```
---
## 💡 Tips
| Tip                 | Description                                            |
| ------------------- | ------------------------------------------------------ |
| `Register`          | Required in every page using the control               |
| `runat="server"`    | Always required for server-side controls               |
| `Public properties` | Use to expose internal data from the UserControl       |
| `Events`            | Can raise custom events from user control to host page |---
## 🔁 Bonus: Raising Events to Parent Page
In `MyUserControl.ascx.cs`:
```csharp
public event EventHandler ButtonClicked;
protected void btnClick_Click(object sender, EventArgs e)
{
    ButtonClicked?.Invoke(this, EventArgs.Empty);
}
```
In `Default.aspx.cs`:
```csharp
protected void Page_Init(object sender, EventArgs e)
{
    MyUserControl1.ButtonClicked += (s, args) =>
    {
        Response.Write("Handled from parent page.");
    };
}
```
---
Would you like me to convert this logic into **ASP.NET Core with Razor Components** or **MVC Partial Views** for modern usage?
