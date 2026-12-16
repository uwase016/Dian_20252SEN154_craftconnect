
-- Student: Ishimwe Uwase Diane
-- Student ID: 20252SEN154
-- Group: I
-- Project: CraftConnect Rwanda
-- Phase VI: SQL Trace Transaction 1

-- Start SQL tracing
EXEC DBMS_SESSION.SESSION_TRACE_ENABLE(
    WAITS => TRUE,
    BINDS => TRUE
);

-- Transaction 1: Audit summary
SELECT TABLE_NAME,
       OPERATION,
       RESULT,
       COUNT(*) AS TOTAL
FROM AUDIT_LOG
GROUP BY TABLE_NAME, OPERATION, RESULT
ORDER BY TABLE_NAME, OPERATION;

-- Stop SQL tracing
EXEC DBMS_SESSION.SESSION_TRACE_DISABLE;
