---
url: software-security-p1-0001
title: Software Security
chapters:
  - Software Security
subtitle: Authentication
description: In this post We know about **Authentication**
categories:
  - Software Security
tags:
  - SAML
  - OAuth 2.0
  - OIDC
companies: []
date: 2008-01-04 09:00:00
lastmod: 2008-01-04 09:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
SSO (Single Sign‑On) is a way to let users log in once and then access multiple applications or systems without needing to re‑enter their credentials each time. It’s widely used in enterprises to simplify authentication and improve security.
### 🔑 Core Idea
- **One identity, many apps:** You authenticate with a trusted system (Identity Provider, or IdP), and that system vouches for you to other applications (Service Providers, or SPs).
- **Fewer passwords:** Instead of remembering separate logins for each app, you just sign in once.
### ⚙️ How It Works
1. You try to access an application (SP).
2. The app redirects you to the IdP (like Microsoft Entra ID, Okta, or Google Workspace).
3. You log in at the IdP (with password, MFA, etc.).
4. The IdP sends a secure token (SAML, OAuth, or OIDC) back to the app.
5. The app validates the token and grants access — no extra login needed.
### 📌 Benefits
- **Convenience:** One login for many apps.
- **Security:** Credentials are only entered at the IdP, reducing exposure.
- **Centralized control:** IT can enforce policies like MFA or conditional access in one place.
### 🔄 Common Protocols
| Protocol      | Purpose                         | Typical Use                           |
| ------------- | ------------------------------- | ------------------------------------- |
| **SAML**      | Authentication                  | Enterprise web apps (Salesforce, SAP) |
| **OAuth 2.0** | Authorization                   | APIs, mobile apps                     |
| **OIDC**      | Authentication (built on OAuth) | Modern web/mobile apps                |
