
-- Student: Ishimwe Uwase Diane
-- Student ID: 20252SEN154
-- Group: I
-- Project: CraftConnect Rwanda
-- Phase VI: DML Date Validation Function

CREATE OR REPLACE FUNCTION FN_IS_DML_ALLOWED (
    P_CHECK_DATE IN DATE DEFAULT SYSDATE
)
RETURN NUMBER
IS
    V_DATE DATE := TRUNC(NVL(P_CHECK_DATE, SYSDATE));
    V_HOLIDAY_COUNT NUMBER;
    V_DAY VARCHAR2(3);
BEGIN
    -- Check the day of the week
    V_DAY := TO_CHAR(V_DATE, 'DY',
                     'NLS_DATE_LANGUAGE=ENGLISH');

    -- Check whether the date is a public holiday
    SELECT COUNT(*)
    INTO V_HOLIDAY_COUNT
    FROM HOLIDAYS
    WHERE TRUNC(HOLIDAY_DATE) = V_DATE;

    -- Monday to Friday are not allowed
    IF V_DAY IN ('MON', 'TUE', 'WED', 'THU', 'FRI') THEN
        RETURN 0;
    END IF;

    -- Public holidays are not allowed
    IF V_HOLIDAY_COUNT > 0 THEN
        RETURN 0;
    END IF;

    -- Weekend and not a holiday
    RETURN 1;
END;
/
