-- Student: Ishimwe Uwase Diane
-- Student ID: 20252SEN154
-- Group: I
-- Project: CraftConnect Rwanda
-- Phase VI: Audit Report

-- 1. Display all audit records
SELECT *
FROM AUDIT_LOG
ORDER BY ACTION_DATE;

-- 2. Count allowed and denied operations
SELECT RESULT, COUNT(*) AS TOTAL
FROM AUDIT_LOG
GROUP BY RESULT;

-- 3. Count attempts by table and operation
SELECT TABLE_NAME,
       OPERATION,
       RESULT,
       COUNT(*) AS TOTAL
FROM AUDIT_LOG
GROUP BY TABLE_NAME, OPERATION, RESULT
ORDER BY TABLE_NAME, OPERATION;

-- 4. Display users who performed operations
SELECT USER_NAME,
       COUNT(*) AS TOTAL_ATTEMPTS
FROM AUDIT_LOG
GROUP BY USER_NAME;
