---
url: dot_net_asp-p1-0086
title: Dot Net ASP.Net
chapters:
  - ASP.Net
subtitle: Simple Authorization in MVC
description: In this post We know about **Simple Authorization in MVC**
categories:
  - ASP.Net
tags:
  - authorize
  - mvc
companies: []
date: 2007-05-10 03:00:00
lastmod: 2007-05-10 03:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
ஒரு Controller முழுதும் Authorization என்பதை பயன்படுத்த வேண்டும் என்றால், [Authorize] என்னும் Attribute'யை பயன்படுத்த வேண்டும்.
இரண்டு வகையான Authorization MVCல் உள்ளது.
Controller Level AuthorizationAction Level Authorization
 
 [Authorize]
public class HomeController : Controller
    {
         public ActionResult Index()
         {
        }
        public ActionResult About()
         {
        }
     }
தற்போது மேற்கண்ட
 http://localhost:1033/ என்பது தானாகவே
 http://localhost:1033/Account/LogOn?ReturnUrl=%2f
எனும் மாற்றம் செய்யப்படுகிறது.
மேற்கண்டது Controller Level Authorization ஆகும்.
     public class HomeController : Controller
     {
         public ActionResult Index()
         {
        }
         [Authorize]
         public ActionResult About()
         {
        }
     }
இது Action Level Authorization Filter ஆகும். மேலும்
[Authorize] 
publicclassAccountController : Controller
{ 
[AllowAnonymous] 
public ActionResult Login() { } 
public ActionResult Logout() { } 
}
இதில் Login பக்கத்தை பார்க்க எந்த ஒரு அனுமதியும் தேவை இல்லை என்பதை குறிக்கிறது.
