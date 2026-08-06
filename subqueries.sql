1.

SELECT EMPNO, ENAME, DEPTNO
FROM EMP
WHERE DEPTNO =
(
    SELECT DEPTNO
    FROM EMP
    WHERE ENAME='BHARATH'
);

EMPNO ENAME      DEPTNO
----- ---------- ------
101   BHARATH      10
102   RAHUL        10
104   ARJUN        10

2.

SELECT EMPNO, ENAME, SAL
FROM EMP
WHERE SAL >
(
    SELECT AVG(SAL)
    FROM EMP
);

EMPNO ENAME      SAL
----- ---------- -----
101   BHARATH    50000
104   ARJUN      70000

3.

SELECT ENAME, JOB
FROM EMP E
WHERE EXISTS
(
    SELECT 1
    FROM EMP M
    WHERE M.EMPNO = E.MGR
);

ENAME      JOB
---------- ----------
RAHUL      CLERK
PRIYA      ANALYST
ARJUN      SALESMAN
KIRAN      CLERK

4.

SELECT EMPNO, ENAME, SAL
FROM EMP
WHERE SAL < ALL
(
    SELECT SAL
    FROM EMP
    WHERE DEPTNO=10
);

EMPNO ENAME      SAL
----- ---------- -----
103   PRIYA      30000
104   ARJUN      25000
105   KIRAN      40000

5.

SELECT EMPNO, ENAME, DEPTNO, MGR
FROM EMP
WHERE (DEPTNO, MGR)=
(
    SELECT DEPTNO, MGR
    FROM EMP
    WHERE ENAME='BHARATH'
)
AND ENAME<>'BHARATH';

EMPNO ENAME      DEPTNO MGR
----- ---------- ------ ----
102   RAHUL        10   100
104   ARJUN        10   100

6.

SELECT EMPNO, ENAME
FROM EMP
WHERE DEPTNO IN
(
    SELECT DEPTNO
    FROM EMP
    WHERE ENAME LIKE '%R%'
);

EMPNO ENAME
----- ----------
101   BHARATH
102   RAHUL
103   PRIYA
104   ARJUN

7.

SELECT ENAME, DEPTNO, JOB
FROM EMP
WHERE DEPTNO =
(
    SELECT DEPTNO
    FROM DEPT
    WHERE LOC='NEW YORK'
);

ENAME      DEPTNO   JOB
---------- -------- ----------
BHARATH       10    MANAGER
RAHUL         10    CLERK
ARJUN         10    ANALYST

8.

ACCEPT P_LOC CHAR PROMPT 'Enter Location : '

SELECT ENAME, JOB, DEPTNO
FROM EMP
WHERE DEPTNO =
(
    SELECT DEPTNO
    FROM DEPT
    WHERE LOC='&P_LOC'
);

ENAME      JOB        DEPTNO
---------- ---------- ------
PRIYA      ANALYST      20
KIRAN      CLERK        20

9.

SELECT ENAME, SAL
FROM EMP
WHERE MGR =
(
    SELECT EMPNO
    FROM EMP
    WHERE ENAME='KING'
);

ENAME      SAL
---------- -----
BHARATH    50000
RAHUL      45000
PRIYA      40000

10.

SELECT EMPNO, ENAME, DEPTNO
FROM EMP
WHERE DEPTNO =
(
    SELECT DEPTNO
    FROM EMP
    WHERE ENAME='JAMES'
);

EMPNO ENAME      DEPTNO
----- ---------- ------
106   JAMES        20
103   PRIYA        20
105   KIRAN        20

11.

SELECT EMPNO, ENAME, SAL, DEPTNO
FROM EMP E
WHERE SAL <
(
    SELECT AVG(SAL)
    FROM EMP
    WHERE DEPTNO = E.DEPTNO
);

EMPNO ENAME      SAL     DEPTNO
----- ---------- ------- ------
102   RAHUL      30000      10
104   PRIYA      35000      20
105   KIRAN      28000      20


12.

SELECT LOC,
(
    SELECT AVG(SAL)
    FROM EMP
    WHERE EMP.DEPTNO = DEPT.DEPTNO
) AS AVG_SALARY
FROM DEPT;

LOC          AVG_SALARY
------------ ----------
NEW YORK        45000
DALLAS          38000
CHENNAI         52000

13.

ACCEPT N NUMBER PROMPT 'Enter N Value : '

SELECT *
FROM
(
    SELECT EMPNO, ENAME, SAL
    FROM EMP
    ORDER BY SAL
)
WHERE ROWNUM <= &N;

EMPNO ENAME      SAL
----- ---------- -----
105   KIRAN      25000
102   RAHUL      30000
103   PRIYA      35000

14.

ACCEPT N NUMBER PROMPT 'Enter N Value : '

SELECT *
FROM
(
    SELECT *
    FROM EMP
    ORDER BY EMPNO DESC
)
WHERE ROWNUM <= &N;

EMPNO ENAME      JOB        SAL
----- ---------- ---------- -----
110   ARJUN      ANALYST    55000
109   PRIYA      CLERK      30000
108   RAHUL      MANAGER    70000

15.SELECT EMPNO, ENAME, JOB, DEPTNO
FROM EMP
WHERE DEPTNO =
(
    SELECT DEPTNO
    FROM DEPT
    WHERE LOC='DALLAS'
)
ORDER BY ENAME;

EMPNO ENAME      JOB         DEPTNO
----- ---------- ----------- ------
103   BHARATH    MANAGER       20
105   KIRAN      CLERK         20
106   PRIYA      ANALYST       20

16.SELECT E.EMPNO,
       E.ENAME,
       E.SAL,
       A.AVGSAL
FROM EMP E,
(
    SELECT DEPTNO,
           AVG(SAL) AVGSAL
    FROM EMP
    GROUP BY DEPTNO
) A
WHERE E.DEPTNO = A.DEPTNO
AND E.SAL < A.AVGSAL;

EMPNO ENAME      SAL     AVGSAL
----- ---------- ------- -------
102   RAHUL      30000    40000
104   PRIYA      35000    47500
105   KIRAN      28000    47500

17.

WITH DEPTSAL AS
(
    SELECT DEPTNO,
           SUM(SAL) TOTALSAL
    FROM EMP
    GROUP BY DEPTNO
)
SELECT D.LOC,
       DS.TOTALSAL
FROM DEPT D,
     DEPTSAL DS
WHERE D.DEPTNO = DS.DEPTNO
AND DS.TOTALSAL <
(
    SELECT AVG(SAL)
    FROM EMP
);

LOC          TOTALSAL
------------ --------
CHENNAI       42000