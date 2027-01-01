---
url: jquery-p1-0001
title: jQuery
chapters:
  - jQuery
subtitle: A simple JQuery Program
description: In this post We know about **A simple JQuery Program**
categories:
  - இணையம்
tags:
  - hide
  - jquery
companies: []
date: 2007-07-28 21:00:00
lastmod: 2007-07-28 21:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
இந்த நிரல் மூலம் என்னும் tag கொண்ட உள்ளடக்கங்களை அதன் மீது click செய்யும் பொழுது மறையும்படி செய்யப்போகிறோம்.               

hide_tag.html     
​                     
```html
<html>
	<head>
		<script type="text/javascript" src="jquery.js"/>
		<script type="text/javascript">                  
			$(document).ready(
				function () {
				$("hide").click(
					function () {
					$(this).hide();
				});
			});
		</script>
	</head>
			<body>                 
				<hide>
					If you click on me, I will disappear.
				</hide>              				                  
				<hide>
					If you click on me too...
				</hide>           
				<hide>
					If you click on me also
				</hide>
			</body>
		</html>   
```
​    
மேற்கண்ட வரிகளின் மேல் கிளிக் செய்தால் அவற்றின் உள்ளடக்கம் மறையும்.
