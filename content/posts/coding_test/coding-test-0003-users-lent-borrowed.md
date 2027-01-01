---
url: coding-test-0003
title: Coding Test IQs
chapters:
  - Coding Test IQs
subtitle: Calculate each user lent borrowed with net amount
description: In this post We know about **Calculate each user lent borrowed with net amount**
categories:
  - Algorithms
tags:
  - Transactions
companies: []
date: 2006-10-30 00:00:00
lastmod: 2006-10-30 00:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
You are given a list of lending transactions between multiple users. Each transaction has:

- A lender (person who lent the money)
- A list of borrowers (people who borrowed)
The amount lent, which is equally divided among all borrowers in that transaction.  

Your task is to write a program to calculate for each user:
-The total amount they lent
-The total amount they borrowed
-Their net position = total lent - total borrowed

* transactions = [
* {"lender": "A", "borrowers": ["B", "C"], "amount": 500},
* {"lender": "B", "borrowers": ["C", "D"], "amount": 250},
* {"lender": "C", "borrowers": ["A", "B", "C"], "amount": 300},
* // ... n such transactions ]
## Userstanding?
Need to Calculate eachUser 
- TotalAmountLent
- TotalAmountBorrowed
- TotalAmountNet
## How?
```csharp
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
namespace LendBorrowNetTransaction
{
    internal class Program
    {
        //Models
        class TransactionE
        {
            public string User { get; set; }
            public List<string> Borrowers { get; set; }
            public double LendAmount { get; set; }
        }
        class ResultTransactionNetE
        {
            //Your task is to write a program to calculate for each user:
            //The total amount they lent
            //The total amount they borrowed
            //Their net position = total lent - total borrowed
            public string User { get; set; }
            public double TotalLend { get; set; }
            public double TotalBorrow { get; set; }
            public double NetAmount { get { return TotalLend - TotalBorrow; } }
        }
        static void Main(string[] args)
        {
            //transactions = [
            //{ "lender": "A", "borrowers": ["B", "C"], "amount": 500},
            //{ "lender": "B", "borrowers": ["C", "D"], "amount": 250},
            //{ "lender": "C", "borrowers": ["A", "B", "C"], "amount": 300}
            //]
            //Insert Transaction Details
            List<TransactionE> lstTransactionE = new List<TransactionE>();
            lstTransactionE.Add(new TransactionE
            {
                User = "A",
                Borrowers = new List<string> { "B", "C" },
                LendAmount = 500,
            });
            lstTransactionE.Add(new TransactionE
            {
                User = "B",
                Borrowers = new List<string> { "C", "D" },
                LendAmount = 250,
            });
            lstTransactionE.Add(new TransactionE
            {
                User = "C",
                Borrowers = new List<string> { "A", "B", "C" },
                LendAmount = 500,
            });
            //Get allUsers List
            //var allUsers = lstTransactionE
            //    .Select(s => s.User)
            //    .Union(
            //    u => u.Borrowers
            //    );
            var allUsersNetDetails = new Dictionary<string, ResultTransactionNetE>();
            //Add total lend amount
            //Add total borrow amount
            //Display result
            foreach (var feTransactionE in lstTransactionE)
            {
                if (allUsersNetDetails.ContainsKey(feTransactionE.User) == false)
                {
                    allUsersNetDetails.Add(feTransactionE.User, new ResultTransactionNetE());
                }
                allUsersNetDetails[feTransactionE.User].TotalLend += feTransactionE.LendAmount;
                foreach (var feBorrower in feTransactionE.Borrowers)
                {
                    if (allUsersNetDetails.ContainsKey(feBorrower) == false)
                    {
                        allUsersNetDetails.Add(feBorrower, new ResultTransactionNetE());
                    }
                    //The amount lent, which is equally divided among all borrowers in that transaction.
                    var shareAmount = feTransactionE.LendAmount / feTransactionE.Borrowers.Count();
                    allUsersNetDetails[feTransactionE.User].TotalBorrow += shareAmount;
                }
            }
            //Display the results
            //<---- Interviewer dont need more code He select me for the company
        }
    }
}
```
## Types
