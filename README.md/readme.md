# Data Analyst Assignment

This repository contains solutions for SQL, Spreadsheet, and Python tasks as part of the Data Analyst assignment.

------------------------------------------------------------

## Project Structure

SQL/
Contains database schema setup and analysis queries for:

• Hotel Management System
• Clinic Management System

Files:
01_Hotel_Schema_Setup.sql
02_Hotel_Queries.sql
03_Clinic_Schema_Setup.sql
04_Clinic_Queries.sql


Spreadsheets/
Ticket_Analysis.xlsx includes:

• Ticket dataset
• Feedback dataset
• VLOOKUP implementation
• Same-day ticket analysis
• Same-hour ticket analysis
• Pivot-based outlet insights


Python/
Contains two scripts:

01_Time_Converter.py
Converts minutes into hours and remaining minutes

Example:
Input: 130
Output: 2 hrs 10 minutes


02_Remove_Duplicates.py
Removes duplicate characters from a string

Example:
Input: programming
Output: progamin


------------------------------------------------------------

## SQL Tasks Summary

Hotel System:

• Last booked room retrieval
• November billing calculation
• Bills greater than 1000 filtering
• Most and least ordered item per month
• Second highest bill detection


Clinic System:

• Revenue grouped by sales channel
• Monthly revenue analysis
• Monthly profit/loss calculation
• Doctor-wise revenue
• Highest revenue month


------------------------------------------------------------

## Spreadsheet Tasks Summary

Implemented:

• VLOOKUP between ticket and feedback sheets
• Same-day ticket comparison
• Same-hour ticket comparison
• Pivot-based outlet-level summary


------------------------------------------------------------

## Python Tasks Summary

Implemented:

• Time conversion using integer division and modulo
• Duplicate character removal using loop logic


------------------------------------------------------------

## Assumptions

• Sample datasets were used where required
• Date formatting handled using SQL TO_CHAR
• Excel formulas implemented with exact match lookup
• Scripts tested for normal inputs and edge cases


------------------------------------------------------------

## How to Run

SQL:
Execute scripts sequentially inside any SQL environment (Oracle / MySQL compatible)

Python:
Run scripts using:

python filename.py


Spreadsheet:
Open Ticket_Analysis.xlsx and refresh formulas if needed