-- ============================================
-- BASIC SQL ASSIGNMENTS
-- ============================================

-- 1
SELECT ENAME, SAL, COMM
FROM EMP
WHERE COMM IS NOT NULL
ORDER BY 2 DESC, 3 DESC;

-- 2
SELECT DISTINCT JOB
FROM EMP;

-- 3
SELECT EMPNO AS "Emp #",
       ENAME AS "Employee",
       JOB AS "Job",
       HIREDATE AS "Hire Date"
FROM EMP;

-- 4
SELECT ENAME || ', ' || JOB AS "Employee and Title"
FROM EMP;

-- 5
SELECT EMPNO,
       ENAME,
       JOB,
       HIREDATE,
       MGR AS THE_OUTPUT
FROM EMP;

-- 6
SELECT ENAME,
       JOB,
       HIREDATE
FROM EMP
WHERE ENAME IN ('SCOTT','TURNER')
ORDER BY HIREDATE;

-- 7
SELECT ENAME,
       DEPTNO
FROM EMP
WHERE DEPTNO IN (20,30)
ORDER BY ENAME;

-- 8
SELECT ENAME AS "Employee",
       SAL AS "Monthly Salary"
FROM EMP
WHERE SAL BETWEEN 2000 AND 3000
AND DEPTNO IN (20,30);

-- 9
SELECT ENAME,
       HIREDATE
FROM EMP
WHERE TO_CHAR(HIREDATE,'YYYY')='1981';

-- 10
ACCEPT AMT NUMBER PROMPT 'Enter Salary : '

SELECT ENAME,
       SAL
FROM EMP
WHERE SAL > &AMT;

-- 11
SELECT ENAME,
       JOB
FROM EMP
WHERE MGR IS NULL;

-- 12
ACCEPT MID NUMBER PROMPT 'Enter Manager ID : '

SELECT EMPNO,
       ENAME,
       SAL,
       DEPTNO
FROM EMP
WHERE MGR=&MID
ORDER BY ENAME;

-- 13
ACCEPT MID NUMBER PROMPT 'Enter Manager ID : '

SELECT EMPNO,
       ENAME,
       SAL,
       DEPTNO
FROM EMP
WHERE MGR=&MID;

-- 14
SELECT ENAME
FROM EMP
WHERE ENAME LIKE '__A%';

-- 15
SELECT ENAME
FROM EMP
WHERE ENAME LIKE '%A%'
AND ENAME LIKE '%S%';

-- 16
SELECT ENAME,
       JOB,
       SAL
FROM EMP
WHERE JOB='CLERK'
AND SAL IN (800,950,1300);


