# CraftConnect Rwanda – Artisanal Products and Order Management System

## 1. Project Information

- **Student:** Ishimwe Uwase Diane
- **Student ID:** 20252SEN154
- **Group:** I
- **Course:** INSY 8311 – Database Development with PL/SQL
- **Instructor:** Eric Maniraguha
- **Academic Year:** 2026–2027
- **Database:** Oracle Database 21c XE
- **PDB:** I_20252SEN154_ISHIMWE_CRAFT_DB
- **GitHub Repository:** https://github.com/uwase016/Dian_20252SEN154_craftconnect

## 2. Project Overview

CraftConnect Rwanda is a database system designed to support the management of artisans, handmade products, customers, orders, payments and inventory.

The project aims to improve record keeping, reduce manual work, monitor stock and make order management easier.

## 3. Problem Statement

Many small artisan businesses manage products, customers, orders and stock manually. This can lead to errors, missing records and difficulties tracking business activities.

CraftConnect provides a structured database solution for managing these activities.

## 4. Project Objectives

- Manage artisan and product information.
- Organize product categories.
- Maintain customer records.
- Record and process customer orders.
- Manage payment information.
- Monitor stock movements.
- Apply database security and auditing.
- Generate useful business information.

## 5. Data Source

The project uses the Brazilian Olist e-commerce dataset as a reference for its data design and normalization exercises, together with documented educational sample records used in the CraftConnect database.

Dataset source: https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

Dataset licence and exact downloaded dataset size should be confirmed in `data/dataset_card.md`.

## 6. Business Process

The project business process is the Order Fulfillment Process.

The process was modeled using draw.io and describes the activities involved in receiving customer orders, checking products, processing payments and completing orders.

The business process documentation is stored in `docs/business_process/`.

## 7. Database Design

The database design includes normalization from UNF to 3NF, an Entity Relationship Diagram (ERD) and a data dictionary.

The main database tables are:

- ARTISAN
- CATEGORY
- PRODUCT
- CUSTOMER
- ORDERS
- ORDER_ITEMS
- PAYMENT
- STOCK_MOVEMENTS
- HOLIDAYS
- AUDIT_LOG

Design documentation is stored in `docs/design/`.

## 8. Database Setup and Execution

The project uses Oracle Database 21c XE.

Connect using the project PDB:

`I_20252SEN154_ISHIMWE_CRAFT_DB`

Database user:

`ISHIMWE_ADMIN`

Run the SQL scripts in the correct order:

1. Create and verify the Oracle PDB.
2. Create the required database tables.
3. Insert the sample data.
4. Run data cleaning and loading scripts.
5. Create procedures and functions.
6. Compile the PL/SQL package.
7. Run cursor and analytics scripts.
8. Create triggers and auditing objects.
9. Execute the test scripts.
10. Review the SQL Trace and TKPROF reports.

Refer to the `database/`, `plsql/`, `queries/`, `tests/` and `trace/` folders for the scripts and evidence.

## 9. PL/SQL Implementation

The project includes stored procedures for creating orders, adding order items, updating stock, processing payments and calculating order totals.

Functions support stock checking, product pricing, order totals, customer order counts and product sales.

The `PKG_CRAFTCONNECT` package groups related business operations.

Cursor processing and analytical SQL functions are also included.

## 10. Security and Auditing

The project uses database triggers and an audit log to monitor database operations.

The HOLIDAYS table stores holiday dates. The `FN_IS_DML_ALLOWED` function checks whether a database operation is permitted.

The audit log records information about allowed and denied operations.

Input validation is also demonstrated as part of the SQL injection prevention discussion.

## 11. Innovation

The planned innovation is an Oracle APEX web application for artisan, product, inventory and order management.

The application is being developed separately from the local Oracle PDB. A secure connection between the hosted APEX workspace and the project database is still required before it can be described as a live-connected application.

See the `innovation/` folder for implementation details and evidence.

## 12. Data Pipeline

The project pipeline follows these stages:

1. Data source and collection.
2. Data quality checking and normalization.
3. Oracle PDB and database setup.
4. Data cleaning and loading.
5. PL/SQL business logic.
6. Security, triggers and auditing.
7. Innovation and application development.
8. Final reports and business results.

The pipeline diagram will be stored in `docs/pipeline/data_pipeline.png`.

## 13. Challenges

Some challenges included configuring the Oracle PDB, resolving database permissions, organizing source data, implementing PL/SQL procedures and functions, and testing database triggers.

The project also requires a secure connection between the hosted APEX workspace and the local Oracle database.

## 14. Future Improvements

- Complete the live Oracle APEX integration.
- Add more dashboard reports.
- Improve inventory notifications.
- Add more detailed business analytics.
- Improve user access control.

## 15. References

- Olist. (n.d.). *Brazilian E-Commerce Public Dataset*. Kaggle. https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce
- Oracle. (n.d.). *Oracle Database 21c Documentation*. https://docs.oracle.com/en/database/oracle/oracle-database/21/
- Oracle. (n.d.). *Oracle APEX Documentation*. https://docs.oracle.com/en/database/oracle/apex/
- Oracle. (n.d.). *PL/SQL Language Reference*. https://docs.oracle.com/en/database/oracle/oracle-database/21/lnpls/

---

**Project:** CraftConnect Rwanda  
**Student:** Ishimwe Uwase Diane  
**Student ID:** 20252SEN154  
**Group:** I
