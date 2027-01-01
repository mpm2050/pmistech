---
url: dot_net_asp-p1-0079
title: Dot Net ASP.Net
chapters:
  - ASP.Net
subtitle: Page directives
description: In this post We know about **Page directives**
categories:
  - ASP.Net
tags:
  - asp
  - net
companies: []
date: 2007-04-03 21:00:00
lastmod: 2007-04-03 21:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
What is it?
Page directives are the optional settings that are used by the asp.net page and user controls when compilers process the ASP.net web form pages (aspx. files) and user control (.ascx files).
Page directives place any where in the .aspx or ascx file. But conventional it is used within the files top part.
Syntax:
<%@ [DirectiveName] [Directive atrributes]%>
Types of Directives ASP.NET 2.0:
	
Assembly
	
Control
	
Implement
	
Import
	
Master
	
MasterType
	
OutputCache
	
Page
	
PreviousPageType
	
Register
	
Reference
A simplest way to remeber this is 
A C I I M
MOP
PRR
@ Assembly
Description:
Links an assembly to an ASP.NET application file (such as a Web page, a user control, a master page, or a Global.asax file) during compilation, making all the assembly's classes and interfaces available for use.
Attributes:
Name
A string that represents the name of the assembly to link
<%@ Assembly Name="MyAssembly" %>
Src 
The path to a source file to dynamically compile and link against.
<%@ Assembly Src="MySource.vb" %>
Control Directive
@ Control
Description:
Defines attributes that are specific to user controls (.ascx files) that are used by the ASP.NET page parser and compiler. This directive can be used only with (whose source code is contained in .ascx files)
Attributes:
AutoEventWireup : bool
Indicates whether the control's events are autowired. true if event autowiring is enabled; otherwise, false. The default is true.
ClassName : string
A string that specifies the class name for the control that will be dynamically compiled when the control is requested. This value can be any valid class name and can include the full namespace of a class (a fully qualified class name). If a value for this attribute is not specified, the class name for the compiled control is based on the control's file name.
ClientIDMode : string
Specifies the algorithm to use to generate ClientID values for controls. The default value for a page is AutoID.
Language : string
pecifies the language used when compiling all inline rendering (<% %> and <%= %>) and code declaration blocks within the control. Values can represent any .NET Framework-supported language, including Visual Basic, C#, or JScript. Only one language can be used and specified per control.
<%@ Control Language="VB" EnableViewState="false" %>
Implement Directive
@ Implements
Description:
Indicates that the current ASP.NET application file (Web page, user control, or master page) implements the specified .NET Framework interface.
Attributes:
interface : string
The interface to be implemented on the page or user control.
<!-- A user control that implements an interface. -->
<%@ Control language="C#" ClassName="CalendarUserControl" %>
<%@ implements
interface="System.Web.UI.WebControls.WebParts.IWebPart" %>
<script runat="server">
private string m_Description;
private string m_Title;
private string m_TitleIconImageUrl;
private string m_TitleUrl;
private string m_CatalogIconImageUrl;
[Personalizable]
public string Description
{
get
{
object objTitle = ViewState["Description"];
if (objTitle == null)
return String.Empty;
return (string)objTitle;
}
set
{
ViewState["Description"] = Server.HtmlEncode(value);
}
}
[Personalizable]
public string Title
{
get
{
object objTitle = ViewState["Title"];
if (objTitle == null)
return String.Empty;
return (string)objTitle;
}
set
{
ViewState["Title"] = Server.HtmlEncode(value);
}
}
public string Subtitle
{
get
{
object objSubTitle = ViewState["Subtitle"];
if (objSubTitle == null)
return "Acme Corp";
return (string)objSubTitle;
}
}
[Personalizable]
public string TitleIconImageUrl
{
get
{
object objTitle = ViewState["TitleIconImageUrl"];
if (objTitle == null)
return String.Empty;
return (string)objTitle;
}
set
{
ViewState["TitleIconImageUrl"] = Server.HtmlEncode(value);
}
}
[Personalizable]
public string TitleUrl
{
get
{
object objTitle = ViewState["TitleUrl"];
if (objTitle == null)
return String.Empty;
return (string)objTitle;
}
set
{
ViewState["TitleUrl"] = Server.HtmlEncode(value);
}
}
[Personalizable]
public string CatalogIconImageUrl
{
get
{
object objTitle = ViewState["CatalogIconImageUrl"];
if (objTitle == null)
return String.Empty;
return (string)objTitle;
}
set
{
ViewState["CatalogIconImageUrl"] = Server.HtmlEncode(value);
}
}
</script>
<asp:calendar id="Calendar1" runat="server" />
<!-- A page that registers and hosts the user control. -->
<%@ Page language="C#" %>
<%@ register tagprefix="uc1"
tagname="CalControl"
src="~/CalendarUserControl.ascx" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml" >
<head id="Head1" runat="server">
<title>Calendar Page</title>
</head>
<body>
<form id="form1" runat="server">
<asp:webpartmanager id="manager1" runat="server" />
<asp:webpartzone id="WebPartZone1" runat="server">
<zonetemplate>
<uc1:CalControl id="CalControl1" runat="server"
title="Personal Calendar"
description="My personal calendar for work." />
</zonetemplate>
</asp:webpartzone>
</form>
</body>
</html>
Import Directive
@ Import
Description:
Explicitly imports a namespace into an ASP.NET application file (such as a Web page, a user control, a master page, or a Global.asax file), making all classes and interfaces of the imported namespace available to the file. The imported namespace can be part of the .NET Framework class library or a user-defined namespace.
Attributes:
namespace : string
The fully qualified name of the namespace to import. This can include any of the namespaces included in the .NET Framework or a custom namespace.
Examble:
<%@ Import namespace="value" %>
-----------
A set of namespaces can be automatically imported into .aspx pages. The imported namespaces are defined in the machine-level Web.config file, within the <namespaces> section of the <pages> element. The following namespaces are automatically imported into all pages:
* System
* System.Collections
* System.Collections.Specialized
* System.Configuration
* System.Text
* System.Text.RegularExpressions
* System.Web
* System.Web.Caching
* System.Web.Profile
* System.Web.Security
* System.Web.SessionState
* System.Web.UI
* System.Web.UI.HtmlControls
* System.Web.UI.WebControls
* System.Web.UI.WebControls.WebParts
