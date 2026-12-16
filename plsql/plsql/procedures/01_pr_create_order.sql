
-- Student: Ishimwe Uwase Diane
-- Student ID: 20252SEN154
-- Group: I
-- Project: CraftConnect Rwanda
-- Procedure: Create a customer order

CREATE OR REPLACE PROCEDURE PR_CREATE_ORDER (
    P_CUSTOMER_ID IN CUSTOMER.CUSTOMER_ID%TYPE,
    P_ORDER_ID OUT ORDERS.ORDER_ID%TYPE,
    P_STATUS IN OUT ORDERS.STATUS%TYPE
)
IS
    V_CUSTOMER_ID CUSTOMER.CUSTOMER_ID%TYPE;
BEGIN
    -- Check that the customer exists
    SELECT CUSTOMER_ID
    INTO V_CUSTOMER_ID
    FROM CUSTOMER
    WHERE CUSTOMER_ID = P_CUSTOMER_ID;

    -- Set default order status
    IF P_STATUS IS NULL THEN
        P_STATUS := 'Pending';
    END IF;

    -- Create the order
    INSERT INTO ORDERS (
        CUSTOMER_ID,
        ORDER_DATE,
        STATUS,
        TOTAL_AMOUNT
    )
    VALUES (
        V_CUSTOMER_ID,
        SYSDATE,
        P_STATUS,
        0
    )
    RETURNING ORDER_ID INTO P_ORDER_ID;

    DBMS_OUTPUT.PUT_LINE('Order created successfully.');
    DBMS_OUTPUT.PUT_LINE('Order ID: ' || P_ORDER_ID);

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20001, 'Customer does not exist.');

    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20002,
            'Order creation failed: ' || SQLERRM
        );
END PR_CREATE_ORDER;
/
