MS SQL Server Mini Project: Retail Sales Analysis System
 1. Project Description (Easy to Explain)

This project is about creating a Retail Sales Analysis System for a small store.
The store wants to track products, customers, orders, and sales revenue.
Using SQL Server, we design a database, insert sample data, and run different queries to analyze performance.

What this project shows an interviewer

Your ability to design schemas & relationships

Ability to write Joins, Group By, Window Functions, Subqueries

Ability to do real-time reporting like total sales, best customers, top products

 2. Database Schema (ER Diagram Explanation)
Tables

Products – stores product details
Customers – customer information
Orders – each order placed
OrderItems – items inside each order

Relationships

One Product → Many OrderItems

One Customer → Many Orders

One Order → Many OrderItems

Explain to your interviewer:

 “I created a normalized schema where Orders and OrderItems follow a one-to-many relationship—this avoids duplicate data and improves scalability.”
