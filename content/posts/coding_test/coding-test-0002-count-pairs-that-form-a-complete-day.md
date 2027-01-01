---
url: coding-test-0002
title: Coding Test IQs
chapters:
  - Coding Test IQs
subtitle: 0002 Count Pairs That Form a Complete Day
description: In this post We know about **0002 Count Pairs That Form a Complete Day**
categories:
  - Algorithms
tags:
  - OOP
companies: []
date: 2006-10-26 09:00:00
lastmod: 2006-10-26 09:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---
Given an integer array `hours` representing times in **hours**, return an integer denoting the number of pairs `i`, `j` where `i < j` and `hours[i] + hours[j]` forms a **complete day**.
A **complete day** is defined as a time duration that is an **exact** **multiple** of 24 hours.
For example, 1 day is 24 hours, 2 days is 48 hours, 3 days is 72 hours, and so on.
**Example 1:**
**Input:** hours = [12,12,30,24,24]
**Output:** 2
**Explanation:**
The pairs of indices that form a complete day are `(0, 1)` and `(3, 4)`.
**Example 2:**
**Input:** hours = [72,48,24,3]
**Output:** 3
**Explanation:**
The pairs of indices that form a complete day are `(0, 1)`, `(0, 2)`, and `(1, 2)`.
**Constraints:**
- `1 <= hours.length <= 100`
- `1 <= hours[i] <= 10^9`
## Understanding?
- It is related Hours
- It should returns an integer
- Pairs i < j; hours[i] + hours[j] = complete day
- complete day means complete_day % 24 == 0
## How?
Given is an Array hours = [72,48,24,3]
int compDayCount = 0;
FOR i = 0; i < hours.Length; i++
    FOR j = i + 1; j < hours.Length; j++
        int totHours = hours[i] + hours[j]
        double totHours = totHours % 24
        IF totHours == 0 THEN
            compDayCount ++
        ENDIF
    ENDFOR 
ENDFOR
return compDayCount
## Solution in c#
``` csharp
public class Solution {
    public int CountCompleteDayPairs(int[] hours) {
      int n = hours.Length;
        int result=0;
        for(int i=0; i<n; i++)
        {
            for(int j=i+1; j<n; j++)//i < j
            {
                int sum = hours[i]+hours[j];
                if(sum%24==0) result++;
            }
        }
        return result;
    }
}


public class Solution {
    public int CountCompleteDayPairs(int[] hours) {
         int[] modCount = new int[24];
        int count = 0;
        foreach (int h in hours)
        {
            int remainder = h % 24;
            int complement = (24 - remainder) % 24; // to handle remainder = 0
            count += modCount[complement];
            modCount[remainder]++;
        }
        return count;
    }
}
```
Further Answers available at [3184. Count Pairs That Form a Complete Day I](https://leetcode.com/problems/count-pairs-that-form-a-complete-day-i/)
