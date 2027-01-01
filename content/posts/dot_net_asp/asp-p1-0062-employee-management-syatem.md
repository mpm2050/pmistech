---
url: dot_net_asp-p1-0062
title: Dot Net ASP.Net
chapters:
  - ASP.Net
subtitle: Employee Management Syatem
description: In this post We know about **Employee Management Syatem**
categories:
  - ASP.Net
tags:
  - asp
  - net
companies: []
date: 2007-01-21 09:00:00
lastmod: 2007-01-21 09:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
சில நாட்கள் முன்னர், ஒரு கம்பனிக்கு நேர்முகத் தேர்வுகாகச் சென்று இருந்தேன். அங்கு எனக்கு கொடுக்கப்பட்ட ஒரு நிரல்திட்டம் - program - இது ஆகும். எனக்கு அவ்வளவாக ASP.NET மற்றும் அதன் பயன்பாடு பற்றி நேரடியான தொழில்துறை அனுபவம் இல்லை. இருந்து பல முயற்சிகளுக்குப் பின்னர் ASP.NET பற்றிய எனது அறிவை வளர்த்துக் கொன்டேன். எனவே என்னால் ஏதோ சில நிரல்களை தயாரிக்க முடியும். அந்த வகையில் EMPLOYEE MANAGEMENT SYSTEM எவ்வாறு உருவாக்கினேன் என்பதை இங்கு மிகச் சுலபமாகக் கூறப போகிறேன்.   ஒரு புதிய ASP.NET நிரல் திட்டத்தை உருவாகவும். அதற்க்கு EmployeeManagementSystem எனப் பெயரிடவும். அதில் Default.aspx என்ற புதிய இணையப் பக்கத்தை உருவாக்கிக் கொள்ளவும். அதன் வடிவமைப்பு பின்வருமாறு அமைத்துக் கொள்ளலாம்.  பிறகு ஒரு master page பக்கத்தை புதிதாக உருவாக்கவும். அதற்க்கு Site.master எனப் பெயரிடவும். இந்த மாஸ்டர் பக்கத்தை வைத்துக் கொண்டு புதிய ஒரே மாதிரியான பக்கங்களை உருவாக்கப் போகிறோம்.  பின்னர் Default.aspx பக்கத்தை Site.master என்னும் பக்கத்துடன் இணைக்கவும். <%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default"  MasterPageFile="~/Site.master"%>  பின்னர் EmployeeNew.aspx என்னும் புதிய பக்கத்தையும் உருவாகிக் கொள்ளவும்.   ஒரு formview கட்டுப்படுத்தியை பக்கத்தில் சேர்க்கவும். <asp:FormView ID="FormView1" runat="server"></asp:FormView> Default.aspx என்னும் பக்கத்தில் Add new Employee என்னும் எழுத்துச் சரத்துடன் EmployeeNew.aspx என்னும் பக்கத்துடன் இணைக்கவும்.   <a href="EmployeeNew.aspx">Add new Employee</a> என்பதை default.aspx பக்கத்தில் உருவாக்கவும்.  பின்னர் ஒரு gridview கட்டுப்படுத்தியை சேர்க்கவும். <asp:GridView ID="GridView1" runat="server"></asp:GridView>  பின்னர் ஒரு புதிய தரவுத் தளத்தை உருவாக்கவும். அதற்க்கு EmployeeDB.mdf எனப் பெயரிடவும். அதில் ஒரு புதிய Table உருவாக்கவும். அதற்க்கு Employee எனப் பெயரிடவும்.   அதில் EmpID primary key மற்றும் Idendity - yes எனவும் குறிப்பிடவும்.  முதல் பக்கத்தில் இருக்கும் gridview உடன் ஒரு sqldatasource'யை இணைக்கவும். இதற்க்காக <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="EmpId" DataSourceID="SqlDataSourceEmployee"> என்ற நிரல் மூலம் இணைக்கலாம்.  பின்னர் இரண்டாம் பக்கத்தில் உள்ள, FormView என்னும் கட்டுப்படுத்தியுடன், ஒரு sqlDataSource'யை இணைக்கவும்.   <asp:FormView ID="FormView1" runat="server" DataKeyNames="EmpId"         DataSourceID="SqlDataSourceEmployee"> என்னும் நிரல்வரி மூலம் இணைக்கலாம்.  மேலும் DefaultMode="Insert" என்று நிரலமைப்பதன் மூலம், formview'வை தரவைச் சேர்க்கும் கட்டுப்படுத்தியாக மாற்ற முடியும்.  மேலும் FormView1_ItemCommand மூலம் பயனர் insert, அல்லது cancel கட்டளையை அழுத்தியவுடன் முதல் பக்கத்திற்கு கொண்டு செல்ல வேண்டும். அதனை பின்வருமாறு செய்யலாம்,  protected void FormView1_ItemCommand(object sender, FormViewCommandEventArgs e)    {                if (e.CommandName == "Cancel")        {            Response.Redirect("Default.aspx");        }    }    protected void FormView1_ItemInserted(object sender, FormViewInsertedEventArgs e)    {                    Response.Redirect("Default.aspx");            } பின்வரும் வெளியிடைப் பெறலாம்.   Employee Management System Add new Employee        EmpId EmpName EmpDesignation EmpLocation EmpStatus  Edit Delete 1 hi all  dfd  dfggf    Edit Delete 5 emp  design  loc    Edit Delete 7         Edit Delete 9         Edit Delete 10 jhj  jjhj  jhjh    Edit Delete 11 kjkjn  ghjg  jghj     இதில் Add new Employee என்னும் தொடுப்பை அழுத்தினால், இரண்டாம் பக்கத்திற்கு கொண்டு செல்லும். அதன் வடிவமைப்பு பின்வருமாறு உள்ளது.  Employee Management System     EmpName:  EmpDesignation:  EmpLocation:  EmpStatus:  Insert  Cancel  Download
