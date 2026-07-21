
-- ============================================
-- SINGLE ROW FUNCTIONS
-- ============================================

-- 1
SELECT SYSDATE AS Date
FROM DUAL;

-- 2
SELECT EMPNO,
       ENAME,
       SAL,
       ROUND(SAL*1.155) AS "New Salary"
FROM EMP;

-- 3
SELECT EMPNO,
       ENAME,
       SAL,
       ROUND(SAL*1.155) AS "New Salary",
       ROUND(SAL*1.155)-SAL AS Increase
FROM EMP;

-- 4
SELECT INITCAP(LOWER(ENAME)) AS Employee,
       LENGTH(ENAME) AS Length
FROM EMP
WHERE ENAME LIKE 'J%'
OR ENAME LIKE 'A%'
OR ENAME LIKE 'M%'
ORDER BY ENAME;

-- 5
ACCEPT L CHAR PROMPT 'Enter First Letter : '

SELECT ENAME
FROM EMP
WHERE ENAME LIKE UPPER('&L')||'%';

-- 6
SELECT ENAME,
       ROUND(MONTHS_BETWEEN(SYSDATE,HIREDATE)) AS MONTHS_WORKED
FROM EMP
ORDER BY MONTHS_WORKED;

-- 7
SELECT ENAME,
       SAL,
       SAL*3 AS "Dream Salaries"
FROM EMP;

-- 8
SELECT ENAME,
       LPAD('$'||SAL,15,' ') AS SALARY
FROM EMP;

-- 9
SELECT ENAME,
       HIREDATE,
       NEXT_DAY(ADD_MONTHS(HIREDATE,6),'MONDAY') AS REVIEW
FROM EMP;

-- 10
SELECT ENAME,
       HIREDATE,
       TO_CHAR(HIREDATE,'DAY') AS DAY
FROM EMP
ORDER BY TO_CHAR(HIREDATE,'D');

-- 11
SELECT ENAME,
       NVL(TO_CHAR(COMM),'No Commission') AS COMM
FROM EMP;

-- 12
SELECT SUBSTR(ENAME,1,8) AS EMPLOYEE,
       RPAD('*',TRUNC(SAL/1000),'*') AS EMPLOYEES_AND_THEIR_SALARIES
FROM EMP
ORDER BY SAL DESC;

-- 13
SELECT ENAME,
       JOB,
       DECODE(JOB,
              'PRESIDENT','A',
              'MANAGER','B',
              'SALESMAN','C',
              'CLERK','D',
              'OTHER') AS GRADE
FROM EMP;

-- 14
SELECT ENAME,
       JOB,
       CASE JOB
            WHEN 'PRESIDENT' THEN 'A'
            WHEN 'MANAGER' THEN 'B'
            WHEN 'SALESMAN' THEN 'C'
            WHEN 'CLERK' THEN 'D'
            ELSE 'OTHER'
       END AS GRADE
FROM EMP;