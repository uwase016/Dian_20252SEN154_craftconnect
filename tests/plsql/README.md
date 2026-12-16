
## Phase V - Testing and Results

### 1. Compilation Results
All five procedures, five functions, and the PKG_CRAFTCONNECT package were compiled successfully.

All 12 database objects showed VALID status. The USER_ERRORS query returned no rows.

### 2. Cursor and Bulk Processing
An explicit cursor and BULK COLLECT were used to identify products with stock of 10 or less.

Four low-stock products were identified:
- Traditional Basket
- Decorative Basket
- Clay Pot
- Decorative Vase

### 3. Window Function Results
Four analytical queries were implemented using:
- RANK()
- LAG()
- SUM() OVER
- DENSE_RANK()

The calculated order totals were:
- Order 1: 38,000 RWF
- Order 2: 24,000 RWF
- Order 3: 30,000 RWF

Total calculated sales: 92,000 RWF.

### 4. Testing Results
The five standalone functions and package function were tested successfully.

The package procedure CALCULATE_ORDER_TOTAL was also tested successfully. The test used SAVEPOINT and ROLLBACK to avoid keeping the test update.

### 5. Evidence
Screenshots of compilation, package, cursor, analytics, testing, PDB identity, and compilation errors are stored in screenshots/phase5/.
