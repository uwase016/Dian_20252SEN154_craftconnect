
-- Student: Ishimwe Uwase Diane
-- Student ID: 20252SEN154
-- Group: I
-- Project: CraftConnect Rwanda
-- Phase VI: SQL Trace Transaction 2

-- Give the second trace a separate filename
ALTER SESSION SET TRACEFILE_IDENTIFIER = 'PHASE6_TX2';

-- Start tracing
BEGIN
    DBMS_SESSION.SESSION_TRACE_ENABLE(
        WAITS => TRUE,
        BINDS => TRUE
    );
END;
/

-- Transaction 2: Audit activity by user
SELECT USER_NAME,
       RESULT,
       COUNT(*) AS TOTAL_ATTEMPTS
FROM AUDIT_LOG
GROUP BY USER_NAME, RESULT
ORDER BY USER_NAME, RESULT;

-- Stop tracing
BEGIN
    DBMS_SESSION.SESSION_TRACE_DISABLE;
END;
/
