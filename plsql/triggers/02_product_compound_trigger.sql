
-- Student: Ishimwe Uwase Diane
-- Student ID: 20252SEN154
-- Group: I
-- Project: CraftConnect Rwanda
-- Phase VI: Compound Audit Trigger

CREATE OR REPLACE TRIGGER TRG_PRODUCT_COMPOUND
FOR INSERT OR UPDATE OR DELETE ON PRODUCT
COMPOUND TRIGGER

    V_OPERATION VARCHAR2(20);

    BEFORE STATEMENT IS
    BEGIN
        IF INSERTING THEN
            V_OPERATION := 'INSERT';
        ELSIF UPDATING THEN
            V_OPERATION := 'UPDATE';
        ELSIF DELETING THEN
            V_OPERATION := 'DELETE';
        END IF;

        IF FN_IS_DML_ALLOWED(SYSDATE) = 0 THEN
            PR_LOG_AUDIT(
                'PRODUCT',
                V_OPERATION,
                'DENIED',
                'DML blocked on weekday or public holiday'
            );

            RAISE_APPLICATION_ERROR(
                -20001,
                'DML on PRODUCT is not allowed on weekdays or public holidays.'
            );
        END IF;
    END BEFORE STATEMENT;

    AFTER STATEMENT IS
    BEGIN
        PR_LOG_AUDIT(
            'PRODUCT',
            V_OPERATION,
            'ALLOWED',
            'Product operation completed successfully'
        );
    END AFTER STATEMENT;

END TRG_PRODUCT_COMPOUND;
/
