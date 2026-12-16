# CraftConnect Rwanda — Phase V: PL/SQL Development

**Student:** Ishimwe Uwase Diane  
**Student ID:** 20252SEN154  
**Group:** I  
**Course:** INSY 8311 – Database Development with PL/SQL  
**Project:** CraftConnect Rwanda

## 1. Business problems solved by procedures and functions

CraftConnect uses PL/SQL to manage artisans, products, customers, orders and stock.

### Procedures
1. `PR_CREATE_ORDER` – creates a customer order.
2. `PR_ADD_ORDER_ITEM` – adds products and quantities to an order.
3. `PR_UPDATE_STOCK` – updates product stock after a sale or stock addition.
4. `PR_PROCESS_PAYMENT` – records customer payments.
5. `PR_CALCULATE_ORDER_TOTAL` – calculates and updates the total order amount.

These procedures keep important business operations inside the database and help maintain accurate data.

### Functions
1. `FN_GET_ORDER_TOTAL` – calculates the total value of an order.
2. `FN_CHECK_STOCK` – checks whether enough stock is available.
3. `FN_GET_PRODUCT_PRICE` – retrieves a product's price.
4. `FN_CUSTOMER_ORDER_COUNT` – counts orders made by a customer.
5. `FN_GET_PRODUCT_SALES` – calculates the quantity of a product sold.

Functions return values that can be reused in queries and procedures.

## 2. Handling future column changes

I will use `%TYPE` and `%ROWTYPE` in PL/SQL declarations. These attributes allow variables to use the same data types as database columns. This reduces errors if column data types or sizes change.

## 3. Avoiding hardcoded values

Values such as order statuses, payment methods and business rules may change. I will use lookup tables or package constants where appropriate instead of repeating fixed values throughout the code.

## 4. Oracle errors and exception handling

I will handle errors such as:
- `NO_DATA_FOUND` when a requested record does not exist.
- `TOO_MANY_ROWS` when a query returns more than one unexpected row.
- `DUP_VAL_ON_INDEX` when a duplicate value violates a unique constraint.
- `ZERO_DIVIDE` when division by zero occurs.
- `OTHERS` for unexpected errors.

I will provide clear messages to explain what went wrong.

## 5. Transaction management

I will use `COMMIT`, `ROLLBACK` and `SAVEPOINT` where necessary. The calling program should control the final COMMIT or ROLLBACK so that multiple operations can succeed or fail as one transaction.

## 6. Window-function results

I will use window functions to answer these business questions:

1. Rank products according to their sales.
2. Compare each order with the previous order.
3. Calculate running sales totals.
4. Rank customers according to their total spending.
5. Compare product sales within each category.

These results can help CraftConnect identify popular products and valuable customers.

## 7. Proving successful compilation

I will use Oracle's `USER_OBJECTS` and `USER_ERRORS` views to check whether procedures, functions and packages compile successfully.

## 8. Naming conventions

I will use consistent naming conventions:

- Procedures: `PR_`
- Functions: `FN_`
- Packages: `PKG_`
- Cursors: `CUR_`
- Exceptions: `EX_`
- Parameters: `P_`
- Variables: `V_`

Consistent naming makes the code easier to understand, maintain and debug.
