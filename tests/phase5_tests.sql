
-- Student: Ishimwe Uwase Diane
-- Student ID: 20252SEN154
-- Group: I
-- Project: CraftConnect Rwanda
-- Phase V: Function and Package Tests

SET SERVEROUTPUT ON;

BEGIN
    DBMS_OUTPUT.PUT_LINE('TEST 1: GET ORDER TOTAL');
    DBMS_OUTPUT.PUT_LINE(
        'Order 1 total: ' || FN_GET_ORDER_TOTAL(1)
    );

    DBMS_OUTPUT.PUT_LINE('TEST 2: CHECK STOCK');
    DBMS_OUTPUT.PUT_LINE(
        'Product 1 stock check: ' || FN_CHECK_STOCK(1, 2)
    );

    DBMS_OUTPUT.PUT_LINE('TEST 3: GET PRODUCT PRICE');
    DBMS_OUTPUT.PUT_LINE(
        'Product 1 price: ' || FN_GET_PRODUCT_PRICE(1)
    );

    DBMS_OUTPUT.PUT_LINE('TEST 4: CUSTOMER ORDER COUNT');
    DBMS_OUTPUT.PUT_LINE(
        'Customer 1 orders: ' || FN_CUSTOMER_ORDER_COUNT(1)
    );

    DBMS_OUTPUT.PUT_LINE('TEST 5: PRODUCT SALES');
    DBMS_OUTPUT.PUT_LINE(
        'Product 1 sales: ' || FN_GET_PRODUCT_SALES(1)
    );

    DBMS_OUTPUT.PUT_LINE('TEST 6: PACKAGE FUNCTION');
    DBMS_OUTPUT.PUT_LINE(
        'Package order total: ' || PKG_CRAFTCONNECT.GET_ORDER_TOTAL(1)
    );

    DBMS_OUTPUT.PUT_LINE('TEST 7: PACKAGE PROCEDURE');

    DECLARE
        V_TOTAL ORDERS.TOTAL_AMOUNT%TYPE;
    BEGIN
        SAVEPOINT TEST_START;

        PKG_CRAFTCONNECT.CALCULATE_ORDER_TOTAL(1, V_TOTAL);

        DBMS_OUTPUT.PUT_LINE(
            'Package procedure order total: ' || V_TOTAL
        );

        ROLLBACK TO TEST_START;
    END;

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('TEST ERROR: ' || SQLERRM);
END;
/
