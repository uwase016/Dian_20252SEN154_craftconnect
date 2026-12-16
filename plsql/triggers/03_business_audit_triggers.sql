
-- Student: Ishimwe Uwase Diane
-- Student ID: 20252SEN154
-- Group: I
-- Project: CraftConnect Rwanda
-- Phase VI: Business Table Audit Triggers

CREATE OR REPLACE TRIGGER TRG_ARTISAN_AUDIT
BEFORE INSERT OR UPDATE OR DELETE ON ARTISAN
BEGIN
    IF FN_IS_DML_ALLOWED(SYSDATE) = 0 THEN
        PR_LOG_AUDIT('ARTISAN',
            CASE WHEN INSERTING THEN 'INSERT'
                 WHEN UPDATING THEN 'UPDATE'
                 ELSE 'DELETE' END,
            'DENIED', 'Weekday or public holiday');
        RAISE_APPLICATION_ERROR(-20002,
            'ARTISAN changes are not allowed today.');
    END IF;
END;
/

CREATE OR REPLACE TRIGGER TRG_CATEGORY_AUDIT
BEFORE INSERT OR UPDATE OR DELETE ON CATEGORY
BEGIN
    IF FN_IS_DML_ALLOWED(SYSDATE) = 0 THEN
        PR_LOG_AUDIT('CATEGORY',
            CASE WHEN INSERTING THEN 'INSERT'
                 WHEN UPDATING THEN 'UPDATE'
                 ELSE 'DELETE' END,
            'DENIED', 'Weekday or public holiday');
        RAISE_APPLICATION_ERROR(-20003,
            'CATEGORY changes are not allowed today.');
    END IF;
END;
/

CREATE OR REPLACE TRIGGER TRG_CUSTOMER_AUDIT
BEFORE INSERT OR UPDATE OR DELETE ON CUSTOMER
BEGIN
    IF FN_IS_DML_ALLOWED(SYSDATE) = 0 THEN
        PR_LOG_AUDIT('CUSTOMER',
            CASE WHEN INSERTING THEN 'INSERT'
                 WHEN UPDATING THEN 'UPDATE'
                 ELSE 'DELETE' END,
            'DENIED', 'Weekday or public holiday');
        RAISE_APPLICATION_ERROR(-20004,
            'CUSTOMER changes are not allowed today.');
    END IF;
END;
/

CREATE OR REPLACE TRIGGER TRG_ORDERS_AUDIT
BEFORE INSERT OR UPDATE OR DELETE ON ORDERS
BEGIN
    IF FN_IS_DML_ALLOWED(SYSDATE) = 0 THEN
        PR_LOG_AUDIT('ORDERS',
            CASE WHEN INSERTING THEN 'INSERT'
                 WHEN UPDATING THEN 'UPDATE'
                 ELSE 'DELETE' END,
            'DENIED', 'Weekday or public holiday');
        RAISE_APPLICATION_ERROR(-20005,
            'ORDERS changes are not allowed today.');
    END IF;
END;
/

CREATE OR REPLACE TRIGGER TRG_ORDER_ITEMS_AUDIT
BEFORE INSERT OR UPDATE OR DELETE ON ORDER_ITEMS
BEGIN
    IF FN_IS_DML_ALLOWED(SYSDATE) = 0 THEN
        PR_LOG_AUDIT('ORDER_ITEMS',
            CASE WHEN INSERTING THEN 'INSERT'
                 WHEN UPDATING THEN 'UPDATE'
                 ELSE 'DELETE' END,
            'DENIED', 'Weekday or public holiday');
        RAISE_APPLICATION_ERROR(-20006,
            'ORDER_ITEMS changes are not allowed today.');
    END IF;
END;
/

CREATE OR REPLACE TRIGGER TRG_PAYMENT_AUDIT
BEFORE INSERT OR UPDATE OR DELETE ON PAYMENT
BEGIN
    IF FN_IS_DML_ALLOWED(SYSDATE) = 0 THEN
        PR_LOG_AUDIT('PAYMENT',
            CASE WHEN INSERTING THEN 'INSERT'
                 WHEN UPDATING THEN 'UPDATE'
                 ELSE 'DELETE' END,
            'DENIED', 'Weekday or public holiday');
        RAISE_APPLICATION_ERROR(-20007,
            'PAYMENT changes are not allowed today.');
    END IF;
END;
/

CREATE OR REPLACE TRIGGER TRG_STOCK_MOVEMENTS_AUDIT
BEFORE INSERT OR UPDATE OR DELETE ON STOCK_MOVEMENTS
BEGIN
    IF FN_IS_DML_ALLOWED(SYSDATE) = 0 THEN
        PR_LOG_AUDIT('STOCK_MOVEMENTS',
            CASE WHEN INSERTING THEN 'INSERT'
                 WHEN UPDATING THEN 'UPDATE'
                 ELSE 'DELETE' END,
            'DENIED', 'Weekday or public holiday');
        RAISE_APPLICATION_ERROR(-20008,
            'STOCK_MOVEMENTS changes are not allowed today.');
    END IF;
END;
/
