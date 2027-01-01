---
url: api-p1-0002
title: API
chapters:
  - API
subtitle: HTTP/HTML Status Codes
description: In this post We know about **HTTP/HTML Status Codes**
categories:
  - API
tags:
  - Status Codes
companies: []
date: 2006-10-19 03:00:00
lastmod: 2006-10-19 03:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
Here’s a clear and concise overview of **HTTP/HTML Status Codes**, categorized by their type. These are used in web development and APIs to represent the result of an HTTP request.

---

- 1xx – Informational
- 2xx – Success
- 3xx – Redirection
- 4xx – Client Errors
- 5xx – Server Errors
## ✅ **1xx – Informational**
| Code    | Meaning                                                          |
| ------- | ---------------------------------------------------------------- |
| **100** | Continue – Server received request headers, client can proceed   |
| **101** | Switching Protocols – Used in upgrades (e.g., HTTP to WebSocket) |---
## ✅ **2xx – Success**
| Code    | Meaning                                                   |
| ------- | --------------------------------------------------------- |
| **200** | OK – Request succeeded (most common)                      |
| **201** | Created – New resource created (e.g., after POST)         |
| **202** | Accepted – Request accepted for processing, not completed |
| **204** | No Content – Success, but no content returned             |---
## ✅ **3xx – Redirection**
| Code    | Meaning                                                    |
| ------- | ---------------------------------------------------------- |
| **301** | Moved Permanently – Resource moved to a new URL            |
| **302** | Found – Temporary redirect                                 |
| **304** | Not Modified – Cached version can be used (no new content) |---
## ✅ **4xx – Client Errors**
| Code    | Meaning                                                   |
| ------- | --------------------------------------------------------- |
| **400** | Bad Request – Invalid request format or data              |
| **401** | Unauthorized – Authentication required                    |
| **403** | Forbidden – Access denied even with authentication        |
| **404** | Not Found – Resource doesn't exist                        |
| **405** | Method Not Allowed – E.g., POST not allowed on this route |
| **429** | Too Many Requests – Rate limiting (API throttling)        |---
## ✅ **5xx – Server Errors**
| Code    | Meaning                                                |
| ------- | ------------------------------------------------------ |
| **500** | Internal Server Error – Generic server crash           |
| **501** | Not Implemented – Server doesn’t support functionality |
| **502** | Bad Gateway – Invalid response from upstream server    |
| **503** | Service Unavailable – Server is overloaded or down     |
| **504** | Gateway Timeout – Server didn’t respond in time        |---
## 🧪 Use in C# Web APIs
```csharp
return StatusCode(500, "Something went wrong");
return NotFound("User not found");
return Ok(data);
return Created("/users/123", newUser);
```
---
## 🎯 Tip for Interviews
**Know when to use:**
- `200` for GET success
- `201` for POST success
- `204` when no response body is needed
- `400` for validation failures
- `401/403` for auth errors
- `500+` for internal issues
> Next  a **status code cheat sheet PDF** or how to **customize error responses in ASP.NET Core APIs**.
