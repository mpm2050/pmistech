---
url: jquery-p1-13
title: jQuery
chapters:
  - jQuery
subtitle: Jtable Using Pure static List
description: In this post We know about **Jtable Using Pure static List**
categories:
  - நெட்
tags:
  - asp
  - net
  - jtable
  - mvc
companies: []
date: 2007-09-10 09:00:00
lastmod: 2007-09-10 09:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

Model:

 using System;
 
 namespace MVCTest5.Models
 {
     /// &lt;summary&gt;
     /// Description of Employee.
     /// &lt;/summary&gt;
     public class Employee
     {
         public int EmployeeId{get;set;}
         public string EmpFirstName{get;set;}
         public string EmpSecondName{get;set;}
     }
 }

Controller:

using System;
 using System.Collections.Generic;
 using System.Linq;
 using System.Web.Helpers;
 using System.Web.Mvc;
 
 using MVCTest5.Models;
 
 namespace MVCTest5.Controllers
 {
     /// &lt;summary&gt;
     /// Description of EmployeesController.
     /// &lt;/summary&gt;
     public class EmployeesController : Controller
     {
         static List&lt;Employee&gt; objEmployees = new List&lt;Employee&gt;();
         
         public EmployeesController()
         {
             if(objEmployees.Count == 0)
             {
                 objEmployees.AddRange(
                     new List&lt;Employee&gt;{
                         new Employee{EmployeeId = 1, EmpFirstName = "Emp1First", EmpSecondName = "Emp1Scond"},
                         new Employee{EmployeeId = 2, EmpFirstName = "Emp2First", EmpSecondName = "Emp2Scond"},
                         new Employee{EmployeeId = 3, EmpFirstName = "Emp3First", EmpSecondName = "Emp3Scond"}
                     }
                 );
             }
         }
         
         public ActionResult Index()
         {
             return View();
         }
         
         public JsonResult getList(int jtStartIndex,
                                   int jtPageSize,
                                   string jtSorting)
         {
             
             return Json(new {
                             Result = "OK",
                             Records = objEmployees,
                             TotalRecordCount = objEmployees.Count
                         });
         }
         [HttpPost]
         public JsonResult Update(Employee objEmployee)
         {
             var oldEmployee = objEmployees
                 .Where(w=&gt;w.EmployeeId == objEmployee.EmployeeId)
                 .FirstOrDefault();
             
             oldEmployee.EmpFirstName = objEmployee.EmpFirstName;
             oldEmployee.EmpSecondName = objEmployee.EmpSecondName;
             
             return Json(new {
                             Result = "OK",
                             Record = oldEmployee
                         });
         }
         [HttpPost]
         public JsonResult Create(Employee objEmployee)
         {
             objEmployees.Add(objEmployee);
             
             return Json(new {
                             Result = "OK",
                             Record = objEmployee
                         });
         }
         [HttpPost]
         public JsonResult Delete(int EmployeeId)
         {
             var oldEmployee = objEmployees
                 .Where(w=&gt;w.EmployeeId == EmployeeId)
                 .FirstOrDefault();
             
             objEmployees.Remove(oldEmployee);
             
             return Json(new {
                             Result = "OK",
                             Record = oldEmployee
                         });
         }
     }
 }

View:

@{
     ViewBag.Title = "Index";
     Layout = "~/Views/Shared/_Layout.cshtml";
 }
 
 &lt;h2&gt;Index&lt;/h2&gt;
 &lt;div id="EmpContainer" /&gt;
 &lt;=script&gt;
 $(document).ready(function(){
 
 $("#EmpContainer").jtable({
 
 title:"Employee Mangement",
 paging: true,
 pageSize: 10,
 sorting: true,
 defaultSorting: "EmpFirstName ASC",
 actions : {
 listAction : "Employees/getList",
 createAction: "Employees/Create",
 updateAction: "Employees/Update",
 deleteAction: "Employees/Delete",
 },
 fields : {
 
 EmployeeId: { key: true, list: false},
 EmpFirstName: { title: "Employee First Name", },
 EmpSecondName: {title: "Employee Second Name"},
 
 }
 });
 
 $("#EmpContainer").jtable("load");
 
 });
 &lt;=/script&gt;

Layout Page

&lt;!DOCTYPE html&gt;
 &lt;html&gt;
     &lt;head&gt;
         &lt;title&gt;@ViewBag.Title&lt;/title&gt;
         &lt;link href="@Url.Content("~/Content/Site.css")" rel="stylesheet" type="text/css"&gt;
         &lt;link href="@Url.Content("~/Content/themes/base/jquery-ui.min.css")" rel="stylesheet" type="text/css"&gt;
         &lt;link href="@Url.Content("~/Scripts/jtable/themes/jqueryui/jtable_jqueryui.min.css")" rel="stylesheet" type="text/css"&gt;
         
         &lt;=script src="@Url.Content("~/Scripts/modernizr-2.5.3.js")" type="text/javascript"&gt;&lt;/script&gt;
         &lt;=script src="@Url.Content("~/Scripts/jquery-3.4.1.min.js")" type="text/javascript"&gt;&lt;/script&gt;
         &lt;=script src="@Url.Content("~/Scripts/jquery-ui-1.12.1.min.js")" type="text/javascript"&gt;&lt;/script&gt;
         &lt;=script src="@Url.Content("~/Scripts/jtable/jquery.jtable.min.js")" type="text/javascript"&gt;&lt;/script&gt;
     &lt;/head&gt;

Final:

Thats all we have done a sample application using jtable.org plugin using ASP.NET MVC5.
