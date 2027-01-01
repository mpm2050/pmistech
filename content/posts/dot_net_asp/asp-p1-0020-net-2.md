---
url: dot_net_asp-p1-0030
title: Dot Net ASP.Net
chapters:
  - ASP.Net
subtitle: Dot Net ASP.Net
description: In this post We know about ****
categories:
  - ASP.Net
tags:
  - NoTags
companies: []
date: 2006-11-28 00:00:00
lastmod: 2006-11-28 00:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
How to start a new web site project?
through using the following menu we can 
CREATE  new web site application
An window pop up as like shown below. Then select language you have to write the code which may be
	
File System:
The file-based Web site stores all of the fi les for the Web site inside a directory of your choosing. This Web site uses the lightweight ASP.NET development server that is included in Visual Studio 2008. A fi le system site is great when you wish to run and debug your Web site locally but do not want to run a local IIS Web server
(or cannot due to security restrictions on your network).
	
HTTP:
An HTTP-based Web site is used when you are working with a site deployed inside of IIS (either locally or on a remote server). This Web site may be confi gured at
the root of the IIS Web server, or in a virtual directory that is confi gured as an application. Note that a remote server running IIS will have to provide access to your Web fi les using Front Page Server Extensions.
	
FTP:
The FTP-based Web site is useful when you want to connect to your site via FTP to manage your fi les on a remote server.
Then you have to select the which language you will to code the website, Here c#, J#, Visual basic languages available to code the web sites. Which language a favor select the language.
 1: <%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" %>;
 2: 
 3: <!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">;
 4: 
 5: <html xmlns="http://www.w3.org/1999/xhtml" >;
 6: <head runat="server">;
 7:     <title>;Untitled Page</title>;
 8: </head>;
 9: <body>;
 10:     <form id="form1" runat="server">;
 11:     <div>;
 12: 
 13:     </div>;
 14:     </form>;
 15: </body>;
 16: </html>;
After adding the page VS generate default coding for the ASPX application, it seems like the above code, let see what the code tells ?
 1: <%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" %>;
the first line of the cod define the page directives which is enclosed using the <%@ %>; and the attributes also mentioned within the tag and their data.
 2: 
 3: <!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">;
	There must be a DOCTYPE declaration in the document prior to the root element. The public identifier included in the DOCTYPE declaration must reference one of the three DTDs found in DTDsusing the respective Formal Public Identifier. The system identifier may be changed to reflect local system conventions.
<!DOCTYPE html
     PUBLIC "-//W3C//DTD XHTML 1.0 Strict//EN"
     "http://www.w3.org/TR/xhtml1/DTD/xhtml1-strict.dtd">;
<!DOCTYPE html
     PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
     "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">;
<!DOCTYPE html
     PUBLIC "-//W3C//DTD XHTML 1.0 Frameset//EN"
     "http://www.w3.org/TR/xhtml1/DTD/xhtml1-frameset.dtd">;
 4:  
 5: <html xmlns="http://www.w3.org/1999/xhtml" >; 
	
The root element of the document must contain an xmlns declaration for the XHTML namespace [XMLNS].
	
The namespace for XHTML is defined to be http://www.w3.org/1999/xhtml.
 6: <head runat="server">; 
 
	
It says the code should be run at the server.
 7:     <title>;Untitled Page</title>;
 8: </head>;
 9: <body>;
 10:     <form id="form1" runat="server">;
 11:     <div>;
 12: 
 13:     </div>;
 14:     </form>;
 15: </body>;
 16: </html>;
Creating an FTP-Based Web Site
Add new web site project select FTP on fro the drop down box website type,
Enter the location valid FTP site name.
the some extra FTP parameters asked then enter the details,
The select the site is connecting to the server which is present in remoting Is it using Passive mode, or Not.
Select the first check box  to connect the server using passive mode. else skip the check box simply
Active mode of FTP Connection
Passive mode of FTP Connection
Types of ASP.NET Folders:
	
App_Browsers
	
App_Code
	
App_Data
	
App_GlobalResources
	
App_LocalResources
	
App_Themes
	
App_WebReferences
	
Bin
Creating ASPX Pages
Click on the project – >; Select Add New Item
	
provide the name of the file
	
select the which language you want to program the code
	
select which type of code you want, place the code with the designing file, or making separate file for the code, which is present in the check box, Place code in separate file.(HTML layout and an associated code-behind file).
Anatomy of the ASPX page
Let try to understand the Anatomy of the ASPX page. An ASPX page has the main three parts
	
page directives
	
code
	
page layout
 1: <!--page directives-->;
 2: <%@ Page Language="C#" %>;
 3: 
 4: <!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">;
 5: 
 6: <!--code-->;
 7: <script runat="server">;
 8: 
 9:     protected void Button1_Click(object sender, EventArgs e)
 10:     {
 11:         TextBox1.Text = "Hello world";
 12:     }
 13: 
 14:     protected void TextBox1_TextChanged(object sender, EventArgs e)
 15:     {
 16:         TextBox1.Text = "Hello world Changed";
 17:     }
 18: </script>;
 19: 
 20: <!--page layout-->;
 21: <html xmlns="http://www.w3.org/1999/xhtml" >;
 22: <head runat="server">;
 23:     <title>;Untitled Page</title>;
 24: </head>;
 25: <body>;
 26:     <form id="form1" runat="server">;
 27:     <div>;
 28:         <asp:TextBox ID="TextBox1" runat="server" Style="position: static" OnTextChanged="TextBox1_TextChanged">;</asp:TextBox>;
 29:         <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Style="position: static"
 30:             Text="Button" />;</div>;
 31:     </form>;
 32: </body>;
 33: </html>;
	[googleapps domain="docs" dir="document/pub" query="id=1tM8dCPkJAJo_2W4RqycWLhGodDuka4nIp0EpdEtb_TQ&amp;embedded=true" /]
