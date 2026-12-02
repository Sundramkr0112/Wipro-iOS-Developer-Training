# Lab 2A: Functions and Higher-Order Functions

## Objective
Use reusable Swift functions and higher-order functions.

## Requirements

### R1: Reusable functions
- calculateMean(of:)
- findMaximum(in:)
- isValidEmail(_:)
- formatDisplayName(firstName:lastName:)

### R2: Higher-order functions
The program uses filter to select expenses, map to extract amounts, and reduce to calculate total spending.

### R3: Student sorting
Students are sorted by marks in descending order. Students with equal marks are sorted alphabetically by name.

### R4: Loop vs Higher-Order Functions
The loop-based solution uses a for loop and an if condition to calculate total expenses. The higher-order solution uses filter, map and reduce. Both produce the same result. Higher-order functions are concise and readable for data transformations, while loops offer more step-by-step control.

### R5: Clear function design
Functions use meaningful names, parameter labels and explicit return types.

## Test Table

| Test | Input | Expected |
|---|---|---|
| Mean | [10,20,30] | 20 |
| Empty mean | [] | nil |
| Maximum | [4,9,2] | 9 |
| Empty maximum | [] | nil |
| Valid email | user@example.com | true |
| Invalid email | userexample.com | false |
| Display name | john, DOE | John Doe |
| Total expenses | 250+120+180+300 | 850 |
| Loop comparison | Same transactions | 850 |
| Student sorting | Marks with ties | Marks descending, names ascending |

## Optional Extension
The spendingByCategory function uses filter and reduce to generate a report of total expenses by category.

## Run
swift main.swift
