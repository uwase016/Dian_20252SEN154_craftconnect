# CraftConnect Rwanda – Dataset Card

## 1. Dataset Information

- **Project:** CraftConnect Rwanda
- **Source dataset:** Brazilian E-Commerce Public Dataset by Olist
- **Source:** https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce
- **Format:** CSV
- **Purpose:** Database design, normalization, data analysis and order management.

## 2. Dataset Contents

The source dataset includes information about:

- Orders
- Order items
- Customers
- Products
- Sellers
- Payments
- Reviews
- Geolocation
- Product category translation

## 3. Licence

The dataset is published on Kaggle. Refer to the dataset page for its applicable licence and usage conditions.

## 4. Data Preparation

The source data was studied and mapped into the CraftConnect database structure. Database tables were created in Oracle Database 21c XE.

Educational sample records were also used for testing the project database.

## 5. Data Quality

Data preparation considered:

- Missing values
- Duplicate records
- Data types
- Primary keys
- Foreign keys
- Relationships between tables

## 6. Privacy

The project uses educational data. Personal information is not required for the main business operations.

## 7. Limitations

The current CraftConnect database contains a small set of sample records. It is intended to demonstrate database development and PL/SQL operations rather than represent the complete Olist dataset.
