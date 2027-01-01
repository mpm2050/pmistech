---
url: jquery-p1-0010
title: jQuery
chapters:
  - jQuery
subtitle: JQuery Selectors
description: In this post We know about **JQuery Selectors**
categories:
  - இணையம்
tags:
  - jquery
  - selectors
companies: []
date: 2007-08-30 12:00:00
lastmod: 2007-08-30 12:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

            (this)        current html element                  (&quot;#tagval&quot;)        select id having values tagval                  (&quot;p.test&quot;)        select P taged elements which having the class test                  (&quot;p&quot;)        select p taged ement          &#160;  Examples of jQuery Selectors  $(&quot;*&quot;) selects all elements.  $(&quot;p&quot;) selects all &lt;p&gt; elements.  $(&quot;p.intro&quot;) selects all &lt;p&gt; elements with class=&quot;intro&quot;.  $(&quot;p#intro&quot;) selects the first &lt;p&gt; elements with id=&quot;intro&quot;.  $(&quot;:animated&quot;) selects all elements that are currently animated.  $(&quot;:button&quot;) selects all &lt;button&gt; elements and &lt;input&gt; elements of type=&quot;button&quot;.  $(&quot;:even&quot;) selects even elements.  $(&quot;:odd&quot;) selects odd elements.    Some More Examples  Syntax    Description  $(this)    Selects the current HTML element  $(&quot;p#intro:first&quot;)    Selects the first &lt;p&gt; element with id=&quot;intro&quot;  $(&quot;.intro&quot;)    Selects all elements with class=&quot;intro&quot;  $(&quot;#intro&quot;)    Selects the first element with id=&quot;intro&quot;  $(&quot;ul li:first&quot;)    Selects the first &lt;li&gt; element of the first &lt;ul&gt;  $(&quot;ul li:first-child&quot;)    Selects the first &lt;li&gt; element of every &lt;ul&gt;  $(&quot;[href]&quot;)    Selects all elements with an href attribute  $(&quot;[href$='.jpg']&quot;)    Selects all elements with an href attribute that ends with &quot;.jpg&quot;  $(&quot;[href='#']&quot;)    Selects all elements with an href value equal to &quot;#&quot;  $(&quot;[href!='#']&quot;)    Selects all elements with an href value NOT equal to &quot;#&quot;  $(&quot;div#intro .head&quot;)    Selects all elements with class=&quot;head&quot; inside a &lt;div&gt; element with id=&quot;intro&quot;  &#160;  References:     w3schools dot com  
