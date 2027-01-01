---
url: sql-p2-0001
title: SQL Practical
chapters:
  - SQL Practical
subtitle: ACID Principle
description: In this post We know about **ACID Principle**
categories:
  - SQL
tags:
  - ACID
companies: []
date: 2015-04-10 21:00:00
lastmod: 2015-04-10 21:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
### 🔐 **ACID Principles in Database Systems**
**ACID** is a set of properties that guarantee reliable **transaction processing** in a **relational database** system.
The acronym **ACID** stands for:
| Letter | Principle       | Description                                                                    |
| ------ | --------------- | ------------------------------------------------------------------------------ |
| **A**  | **Atomicity**   | All operations in a transaction succeed **completely or not at all**.          |
| **C**  | **Consistency** | A transaction takes the database from one **valid state to another**.          |
| **I**  | **Isolation**   | Concurrent transactions **don’t interfere** with each other.                   |
| **D**  | **Durability**  | Once committed, a transaction’s changes are **permanent**, even after crashes. |
1. Atomicity = "முழுமையாக நடக்க வேண்டும் அல்லது நடக்கவே கூடாது" என்ற தரவுத்தளக் கொள்கை.
2. Consistency = ஒவ்வொரு transaction முடிந்த பின், தரவுத்தளம் எப்போதும் சரியான, ஒழுங்கான நிலையில் இருக்க வேண்டும்.
3. Isolation = ஒவ்வொரு transaction தனித்தனியாக, மற்றவற்றின் தாக்கம் இல்லாமல் இயங்க வேண்டும்.
4. Durability = Transaction commit ஆன பின், அதன் விளைவுகள் நிரந்தரமாக database-இல் சேமிக்கப்பட வேண்டும்; எந்தத் தடங்கலும் அதை அழிக்க முடியாது.
4. 1. அதாவது, மின்சாரம் போனாலும், கணினி crash ஆனாலும், அந்த transaction-ன் முடிவு அழியக்கூடாது---
## ✅ 1. **Atomicity**
**"All or Nothing"**  
If a transaction has multiple steps, **either all succeed or all fail**.
🔍 Example:  
Transferring ₹1000 from Account A to B:
- Debit A
- Credit B
If debit succeeds but credit fails — rollback.

---

## ✅ 2. **Consistency**
**"Valid state to valid state"**  
The database must remain **logically consistent** before and after the transaction.
🔍 Example:  
If a bank balance column must not go negative, the system must reject any transaction that violates this.

---

## ✅ 3. **Isolation**
**"Concurrent transactions don’t collide"**  
One transaction should not see **partial results** of another.
🔍 Example:  
Two users trying to book the **last ticket** simultaneously — isolation ensures only one gets it, based on locking or multiversion control.

---

## ✅ 4. **Durability**
**"Permanent after commit"**  
Once a transaction is committed, changes are saved **even if power goes out or the system crashes**.
🔍 Example:  
After booking a ticket and getting confirmation, the data must persist, even if the server crashes seconds later.

---

## 💡 ACID in SQL
In SQL, you manage transactions using:
```sql
BEGIN TRANSACTION;
-- operations
UPDATE Accounts SET Balance = Balance - 1000 WHERE ID = 1;
UPDATE Accounts SET Balance = Balance + 1000 WHERE ID = 2;
COMMIT; -- or ROLLBACK;
```
---
## 🔁 ACID vs BASE
| Property     | ACID (SQL/Relational DBs) | BASE (NoSQL)           |
| ------------ | ------------------------- | ---------------------- |
| Consistency  | Strong                    | Eventual               |
| Availability | Less in high isolation    | High                   |
| Use case     | Banking, Finance          | Big Data, Social Media |---
Would you like a **real-world SQL example** that violates one of the ACID rules and how to fix it?
