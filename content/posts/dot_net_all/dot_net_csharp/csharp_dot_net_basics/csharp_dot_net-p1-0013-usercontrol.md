---
url: csharp_dot_net-p1-0013
title: CSharp
chapters:
  - CSharp
subtitle: How to create a customized input using UserControl at C#
description: In this post We know about **How to create a customized input using UserControl at C#**
categories:
  - Dot Net
tags:
  - c
  - net
companies: []
date: 2014-05-08 18:00:00
lastmod: 2014-05-08 18:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

It is very difficult job for a reasonable programmer while creating a GUI. In my work experience I got lot of issues based upon the design. But it is very funny one creating a error free design at compile time itself; Here we will try to make a GUI which has; My tester always making issue document uder this very simply.
1. Description serial number,

2. Description

3. Corresponding symbol of the input. Such as dollar means dollar $ symbol displaying at the near by input box,

4. At lasts the input Box.

5. Then dotted lines should be made till the textbox present.
The output seems like below,
Here we create following project structure,
UCText – For user control,

Form1 – The windows should be used for displaying purpose,

CreateUsrInputConrol – Used as a handler to create the user controled object UCtext.

First of all create a windows project from the default template. then create a user control for the windows application project,

The UCtext desing as shown below,
this is a user control which is created by adding new item to the project from the solution explorer. There i create a three labeled with one text boxed control. the i create as per my required design, then i change the size of the whole control(user control) also.

 

then i compiled the project. in the tool box i got new control as shown below,
In the tool box see uner &lt;Your project anme&gt; compoents the newly added er control available now open the form1, just drag and drop method u can add the control to the form1 window simple. But here i trying to handle the process through the class called,CreateaUserInputControl.cs the coding for the class as shwon below,
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Drawing;

namespace WindowsFormsApplication1
{
    class CreateaUserInputControl
    {
        private string _TextDescription = "",
            _LineNumber = "",
            _TextSymbol = "";
        private Point _Location = new Point();

        //private UCText myUseControl = new UCText();
        public string TextDescription

        {
            get { return _TextDescription;}
            set { _TextDescription = value; }

        }

        public string LineNumber
        {
            get { return _LineNumber; }
            set { _LineNumber = value; }

        }

        public string TextSymbol
        {
            get { return _TextSymbol; }
            set { _TextSymbol = value; }

        }

        public Point Location
        {
            get { return _Location; }
            set { _Location = value; }

        }

        public UCText CreateaUserInput()
        {

            if (_LineNumber == ""

                || _TextDescription == ""
                || _TextSymbol == ""
                || (_Location.X == 0 &amp;&amp; _Location.Y == 0))
            {
                throw new NotImplementedException();            }
            UCText myUseControl = new UCText();

            myUseControl.Controls["label1"].Text = _LineNumber;
            myUseControl.Controls["label2"].Text = _TextDescription;
            myUseControl.Controls["label3"].Text = _TextSymbol;
            myUseControl.Location = _Location;

            //to implement the size with dotted line till the text box.
            for (int i = 0; i &lt; 185 &amp;&amp; myUseControl.Controls["label2"].Size.Width &lt;185; i++)
                myUseControl.Controls["label2"].Text += ".";

            return myUseControl;
        }

    }
}
 

then using this class i can simply create number of text objects as per my requirements, I use the following code to create the text objects to the form, the following code should be implemented at the form1.cs file
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Linq;
using System.Text;
using System.Windows.Forms;

namespace WindowsFormsApplication1
{
    public partial class Form1 : Form
    {
        public Form1()
        {
            InitializeComponent();

            CreateaUserInputControl obj = new CreateaUserInputControl();
            obj.LineNumber = "1";
            obj.TextDescription = "Enter the Price of the food";
            obj.TextSymbol = "$";
            obj.Location = new Point(10, 10);

            this.Controls.Add(obj.CreateaUserInput());

            obj.LineNumber = "20";
            obj.TextDescription = "Enter the investment amount";
            obj.Location = new Point(10, 35);
            this.Controls.Add(obj.CreateaUserInput());

            obj.LineNumber = "300";
            obj.TextDescription = "Enter kilometer you wallked daily";
            obj.TextSymbol = "Kg";
            obj.Location = new Point(10, 60);

            this.Controls.Add(obj.CreateaUserInput());
        }
    }
}
the above code create the following out as below,
Whenever you are going to design like above GUI use the usercontrols rather using tradationally creating every control separately.

I hope it is very important thing for GUI designers, I hope it helps your product productivity and occupying memory less, and reducing designing issues. and if u want make change at the desing simply change the user control you can make the different colored GUI for different product. But traditionally they have used chaging the every control to particular desried product color. It is wors way of doing the product color chnage, In my experiance i wont allow this type of coloring scheme for the product.

 

And it is very simple one just changing the user controled dll rather changing whole product projects (dlls) to the particular coloring theme.

Let rocks using the usr control to creat customized user controled product.

 

Have a nice sleep.
