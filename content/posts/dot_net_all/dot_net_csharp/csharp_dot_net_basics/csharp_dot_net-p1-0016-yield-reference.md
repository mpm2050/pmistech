---
url: csharp_dot_net-p1-0016
title: CSharp
chapters:
  - CSharp
subtitle: yield (C# Reference)
description: In this post We know about **yield (C# Reference)**
categories:
  - Dot Net
tags:
  - c
  - net
  - ienumerable
  - keyword
  - yield
companies: []
date: 2014-05-19 15:00:00
lastmod: 2014-05-19 15:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

முன்னுரை:

தேறிய நிரலாளர் yield பற்றியும் அதன் பயன்களைக் குறித்தும் அறிந்து இருக்க வேண்டும். எனவே இங்கு yield திரவி (keyword) பற்றிக் காணப் போகிறோம்.

பயன்பாடு:

yield திரவி ஒரு மறுசெய்கையின் (iteration) விளைவை (return value;) enumerator'ன் வெளியீடாக்க உதவுகிறது.

Used in an iterator block to provide a value to the enumerator object or to signal the end of iteration. It takes one of the following forms:

வரைவுவரி (Syntax):

yield return &lt;expression&gt;;
yield break;
Power(2,8) என்னும் ஒரு நிரலை எழுதுவோம் என வைத்துக் கொள்வோம்.

private static int Power(int number, int exponent)
{
int counter = 0;
int result = 1;
while (counter++ &lt; exponent)
{
result = result * number;
}
return result;
}

வெளியீடு:

256

ஆனால் எனக்குத் தேவை ஒவ்வொரு முறையும் loop செயல்படும் பொழுதும் விளைவை print செய்ய வேண்டும். அதாவது.

2^8 எனக் கொடுத்தால்

2 4 8 16 52 124 256 என வெளியீடாக வர வேண்டும்.

உடனே ஒரு சாதாரண நிரலர்,

private static int Power(int number, int exponent)
{
int counter = 0;
int result = 1;
while (counter++ &lt; exponent)
{
result = result * number;
        Console.Write(result + " ");
}
return result;
}

என மாற்றிவிடுவார். ஆனால் Power என்னும் நிரல் செயலினுள் Console.Write(result + " "); என இடுவததற்க்குப் பதில் Power என்னும் நிரல்செயலியே ஒவ்வொருமுறை வருகின்ற வெளியிடை ஒரு IEnumerable object ஆக மாற்றுவதன் மூலம் நாம் foreach மறுசெய்கையின் மூலம் நமது இஷ்டம் போல் உபயோகம் செய்து கொள்ள முடியும் அல்லவா? இதனைச் செய்யவே yield திரவி உபயோகம் செய்யப்படுகிறது.

static void Main(string[] args)
{
foreach (int enumobj in Power(2, 8))
{
Console.WriteLine(enumobj);
}
Console.Read();
}

 

using System.Collections;

private static IEnumerable Power(int number, int exponent)
{
int counter = 0;
int result = 1;
while (counter++ &lt; exponent)
{
result = result * number;
}
yield return result;
}

இதன் வெளயீடு

2 4 8 16 52 124 256 

எனப் பெறலாம்.

முடிவுரை:

எனவே yield திரவி மூலம் IEnumerable objects உருவாக்க முடியும். return statement முன்னாள் yield சேர்க்கப்பட வேண்டும்.
