---
url: dot_net_asp-p1-0082
title: Dot Net ASP.Net
chapters:
  - ASP.Net
subtitle: State Management View State
description: In this post We know about **State Management View State**
categories:
  - ASP.Net
tags:
  - asp
  - net
  - asp
  - net
  - state
  - management
companies: []
date: 2007-04-25 15:00:00
lastmod: 2007-04-25 15:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
Definition ViewState: 
    
Viewstate is a method of persisting web page (or particular controls) values during postbacks.     Manages the view state of ASP.NET server controls, including pages. 
This class cannot be inherited.       StateBag Class  StateBag class மற்றும் நிலைமைகள் சேமித்தல்:   
ViewState என்னும் Controls class'ல் இருக்கும் குணகம் ஒரு StateBag வகை(Type) யாகும். எனவே StateBag மற்றும் அதன் முக்கிய methods கலைப் பற்றி இங்கு காணப் போகிறோம்.      Properties                         Name          Description                        Count           Gets the number of StateItem objects in the StateBag object.                         Item           Gets or sets the value of an item stored in the StateBag object.                         Keys           Gets a collection of keys representing the items in the StateBag object.                         Values           Gets a collection of the view-state values stored in the StateBag object.                
Methods:     Add
 Adds a new StateItem object to the StateBag object. If the item already exists in the StateBag object, this method updates the value of the item.     Clear Removes all items from the current StateBag object.     Remove Removes the specified key/value pair from the StateBag object.    ViewState குணகம்கடத்தல் (ViewState Inheritance):   ViewState என்பது Control Class'ன் ஒரு குனகம் (Property) ஆகும். எனவே ViewState அனைத்து control'க்கும் குணகம்கடத்தல் செய்யப்பட்டு இருக்கும். உதாரணமாக Label,TextBox போன்ற control'கள் ViewState Property கொண்டு இருக்கும்.      Viewstate என்பது Control class'ன் ஒரு protected virtual StateBag குணகம் (property)     Viewstate.Add() என்னும் method; EnableViewState என்னும் குணகம் மூலம் ஒவ்வொரு குறிபிட்ட Control'களுக்கும் அழைக்கப்படுகிறது.     WebControls களுக்கு EnableViewState default மதிப்பு true. ஆனால் Page control'க்கு EnableViewState மதிப்பு false ஆகும். எனவே ஒரு பக்கத்திற்கு ViewState சேமிக்கப்பட வேண்டும் என்றால் EnableViewState="true" என Page Directives'ல் கூறுப்பட வேண்டும். அதனை பின்வருமாறு குறிப்பிடலாம்.            <%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Site.master"         CodeFile="ViewState.aspx.cs" Inherits="View_State"         
 EnableViewState="true" %>        EnableViewState மூலம் உருவாக்கப்படும் ViewState தரவுகள் (Data) அனைத்தும் __ViewState என்னும் மறைவு மதிப்புகளாக வைக்கப்படும். அது பின்வருமாறு இருக்கும்.            
 
 <input type="hidden" name="__VIEWSTATE" id="__VIEWSTATE" value="/wEPDwUKMTUzMDgzODc5NQ8WAh4OS2V5VmV3U3RhdGVMT0MFCVZhbHVlczM1MxYCZg9kFgICAw9kFgICBQ9         kFgICAQ8PFgIeBFRleHQFCVZhbHVlczM1M2RkZPEC3Oxw4r4Wd9lF7G/oSPttGZhTHeR+lygnAgCk7USC" />      
   public class Control : IComponent, IDisposable, IParserAccessor, IUrlResolutionService, IDataBindingsAccessor, IControlBuilderAccessor, IControlDesignerAccessor, IExpressionsAccessor     {   
 //    
 // Summary:     
 //
 Gets a dictionary of state information that allows you to save and restore     
 //
 the view state of a server control across multiple requests for the same     
 //
 page.     
 //     
 // Returns:     
 //
 An instance of the System.Web.UI.StateBag class that contains the server     
 //
 control's view-state information.     
 [WebSysDescription("Control_State")]     
 [DesignerSerializationVisibility(DesignerSerializationVisibility.Hidden)]     
 [Browsable(false)]     
 protected virtual StateBag ViewState { get; }   
 //    
 // Summary:     
 //
 Gets or sets a value indicating whether the server control persists its view     
 //
 state, and the view state of any child controls it contains, to the requesting     
 //
 client.     
 //     
 // Returns:     
 //
 true if the server control maintains its view state; otherwise false. The     
 //
 default is true.     
 [DefaultValue(true)]      
 [Themeable(false)]     
 [WebCategory("Behavior")]     
 [WebSysDescription("Control_MaintainState")]     
 public virtual bool EnableViewState { get; set; }   }   
      The Property Hierarchy of EnableVieState and Viewstate  Adding items to ViewState:      
  
 ViewState.Add("Key1","Val1");   
 Label1.Text = ViewState["Key1"].ToString();   
 ViewState.Remove("Key1");    
 ViewState.Clear();   
 Label1.Text = ViewState["Key1"].ToString();   
 
 
 உதாரணம்:  படி 1: ஒரு புதிய இணைய நிரல்திட்டத்தை (Project) உருவாக்கிக் கொள்ளவும். அதில் புதிதாக ஒரு இரண்டாம் இணையப் பக்கத்தை (Default2.aspx)
 சேர்க்கவும்.   படி ௨: இரண்டாம் பக்கத்தில் பின்வரும் controls களைச் சேர்க்கவும்.   ஒரு Label1யைச் சேர்க்கவும்.  பின்னர் ஒரு HyperLink1 அதன் இணைப்புத் தொடுப்பாக Default.aspx உருவாக்கவும்.   மேலும் ஒரு Button1 சேர்க்கவும். இந்த கட்டுப்படித்தி (controls) அந்தப் பக்கத்தில் உள்ள மதிப்புகளை வழங்கிக்கு மறுபடியும் அனுப்புகிறது.  படி ௩: முதல் இணையப் பக்கத்திலும் அதே போன்று செய்யவும்.  ஒரு Label1யைச் சேர்க்கவும்.  பின்னர் ஒரு HyperLink1 அதன் இணைப்புத் தொடுப்பாக Default2.aspx (கவனிக்க மாற்றம் உள்ளது) உருவாக்கவும்.   மேலும் ஒரு Button1 சேர்க்கவும். இந்த கட்டுப்படித்தி (controls) அந்தப் பக்கத்தில் உள்ள மதிப்புகளை வழங்கிக்கு மறுபடியும் அனுப்புகிறது.  படி ௫: இரண்டு பக்கங்களிலுமே Page_Load செயளியினுள் பின்வரும் நிரலைச் சேர்க்கவும்.  
 
 
 
 protected void Page_Load(object sender, EventArgs e)    {     
 if (ViewState["clicks"] != null)     
 {     
 ViewState["clicks"] = (int)ViewState["clicks"] + 1;     
 }     
 else     
 {     
 ViewState["clicks"] = 1;     
 }     
 Label1.Text = " ViewState clicks: " + ((int)ViewState["clicks"]).ToString();     }  
 
 
 
 இதில் உள்ள button1 யை click செய்யும் பொழுதெல்லாம் ஒரு எண்ணிக்கை அதிகமாவதைக் காணலாம். அதாவது button click செய்யும் பொழுது postback நடைபெறுகிறது. எனவே ஒவ்வொரு post back கிற்கும் இடையே viewstate மதிப்புகள் சேமிக்கப்படுகின்றன என்பதை அறிய முடிகிறது.  பின்னர் HipherLink எனும் தொடுப்பை click செய்யவும். அது மற்றொரு பக்கத்திற்கு கொண்டு செல்லும், அங்கு புதிய Viewstate மதிப்பு உருவாக்கம் செய்யப்படும்.   ViewStateEncryptionMode:  நமது இணையத் தளம் முழுவதும் ViewState மதிப்புகளை encrypt செய்ய முடியும்.     
 
 
 <configuration>     
 <system.web>      
 <pages viewStateEncryptionMode="Always"/>      
 </system.web>      </configuration>   
 
 
 
 தொகுப்புரை:     ஒரு பக்கத்தில் இருந்து மற்றொரு பக்கத்திற்குச் செல்லும் பொழுது ViewState மதிப்பு அழிந்துவிடுகிறது.     மற்றொரு பக்கத்திற்குச் செல்லும் பொழுது ஒரு பக்கத்தில் உள்ள அனைத்து ViewState மதிப்பு மதிப்புகளும் அழிந்துவிடுகிறது.  
