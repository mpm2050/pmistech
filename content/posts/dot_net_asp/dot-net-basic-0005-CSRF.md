---
url: ' dot_net_asp-0005'
title: ASP.Net
chapters:
  - .Net Basic
subtitle: 0005 Cross-Site Request Forgery (CSRF)
description: In this post We know about **0005 Cross-Site Request Forgery (CSRF)**
categories:
  - Dot Net Basic
tags:
  - Dot Net Basic
companies: []
date: 2007-05-21 00:00:00
lastmod: 2007-05-21 00:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
The correct term you're likely referring to is **Cross-Site Request Forgery (CSRF)**, which is sometimes mistakenly called **"crossed-based posting"** or similar.

---

## 🔐 What is Cross-Site Request Forgery (CSRF)?
**CSRF** is a type of attack where a **malicious website causes a user's browser to perform an unwanted action** on another site where the user is authenticated.
### 🧠 How it works:
1. A user logs into `https://bank.com` and their browser stores the session cookie.
2. Without logging out, the user visits `https://evil.com`.
3. `evil.com` contains hidden code like:
   
   ```html
   <form action="https://bank.com/transfer" method="POST">
      <input type="hidden" name="amount" value="1000">
      <input type="hidden" name="to" value="attacker">
   </form>
   <script>document.forms[0].submit();</script>
   ```
4. The browser **automatically includes the session cookie**, making it look like the request came from the real user.
Result: **Money is transferred without the user's knowledge**.

---

## 🛡️ CSRF Protection in ASP.NET
### In ASP.NET Core MVC or Razor Pages
ASP.NET Core includes **built-in protection** against CSRF using **anti-forgery tokens**.
### ✅ Example:
#### Razor Page or View:
```html
<form method="post">
    @Html.AntiForgeryToken()
    <!-- form fields -->
    <button type="submit">Submit</button>
</form>
```
#### Controller:
```csharp
[HttpPost]
[ValidateAntiForgeryToken]
public IActionResult SubmitForm(MyModel model)
{
    // Form processing logic
}
```
---
### How it works:
- `@Html.AntiForgeryToken()` inserts a hidden input field with a unique token.
- The `ValidateAntiForgeryToken` attribute on the action ensures that:
  
  - The token in the form matches the one stored in the user's session/cookie.
  
  - If they don't match, the request is rejected.
---
## 🔄 Summary:
| Term                                  | Meaning                                                                                                      |
| ------------------------------------- | ------------------------------------------------------------------------------------------------------------ |
| **Cross-site posting**                | May refer to posting data from one site to another (e.g., CSRF attack vector).                               |
| **Cross-Site Request Forgery (CSRF)** | A security vulnerability where unauthorized commands are transmitted from a user trusted by the application. |
| **ASP.NET Protection**                | Use `@Html.AntiForgeryToken()` and `[ValidateAntiForgeryToken]` to prevent CSRF attacks.                     |---
Would you like a CSRF-proofed form example using JavaScript or in Web API scenarios?
