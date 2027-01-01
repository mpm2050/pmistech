---
url: csharp-spec-p1-17-050000
title: CSharp Specification
chapters:
  - CSharp Specification
subtitle: 17-050000 Attributes for Interoperation
description: In this post We know about **17-050000 Attributes for Interoperation**
categories:
  - Dot Net
tags:
  - reference
  - value
companies: []
date: 2013-12-29 06:00:00
lastmod: 2013-12-29 06:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

Note: This section is applicable only to the Microsoft .NET implementation of C#.
17.5.1 Interoperation with COM and Win32 components
The .NET runtime provides a large number of attributes that enable C# programs to interoperate with components written using COM and Win32 DLLs. For example, the DllImport attribute can be used on a static extern method to indicate that the implementation of the method is to be found in a Win32 DLL. These attributes are found in the System.Runtime.InteropServices namespace, and detailed documentation for these attributes is found in the .NET runtime documentation.
17.5.2 Interoperation with other .NET languages
17.5.2.1 The IndexerName attribute
Indexers are implemented in .NET using indexed properties, and have a name in the .NET metadata. If no IndexerName attribute is present for an indexer, then the name Item is used by default. The IndexerName attribute enables a developer to override this default and specify a different name.
namespace System.Runtime.CompilerServices.CSharp
{
	[AttributeUsage(AttributeTargets.Property)]
	public class IndexerNameAttribute: Attribute
	{
		public IndexerNameAttribute(string indexerName) {...}
		public string Value { get {...} } 
	}
}