---
url: csharp_dot_net-p1-0015
title: CSharp
chapters:
  - CSharp
subtitle: RegularExpressions On C#
description: In this post We know about **RegularExpressions On C#**
categories:
  - Dot Net
tags:
  - c
  - net
companies: []
date: 2014-05-16 00:00:00
lastmod: 2014-05-16 00:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---



using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Text.RegularExpressions;

namespace TestRegex
{
    class Program
    {
        static void Main(string[] args)
        {
            Console.WriteLine("Enter the regular expression : ");
            string regularExpression = Console.ReadLine();
            Console.WriteLine("Enter the input for comparision : ");
            string inputComparision = Console.ReadLine();

            if (Regex.IsMatch(inputComparision, regularExpression) == true)
            {
                Console.WriteLine("Input matches with the regular expression.");
            }
            else
            {
                Console.WriteLine("Input does not matches with the regular expression.");
            }
            Console.Read();
        }
    }
}
Match beginning of input

Match only numeric digits

Match exactly 5 characters

Match end of input

^\d{5}$

Output:
C:\&gt;TestRegExp

Enter regular expression: ^\d{5}$

Enter input for comparison: 1234

InputDOESNOTmatchregularexpression.
C:\&gt;TestRegExp

Enter regular expression: ^\d{5}$

Enter input for comparison: 12345

Inputmatchesregularexpression.
