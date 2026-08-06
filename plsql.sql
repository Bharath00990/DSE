# Program 1: Insert Employee if Not Exists, Otherwise Update

```sql
SET SERVEROUTPUT ON;

ACCEPT EID NUMBER PROMPT 'Enter Employee ID : '
ACCEPT ENM CHAR PROMPT 'Enter Employee Name : '
ACCEPT ESAL NUMBER PROMPT 'Enter Employee Salary : '

DECLARE
    V_TOTAL NUMBER;
BEGIN

    SELECT COUNT(*)
    INTO V_TOTAL
    FROM EMP
    WHERE EMPNO=&EID;

    IF V_TOTAL=0 THEN

        INSERT INTO EMP(EMPNO,ENAME,SAL)
        VALUES(&EID,'&ENM',&ESAL);

        DBMS_OUTPUT.PUT_LINE('Employee Added Successfully.');

    ELSE

        UPDATE EMP
        SET ENAME='&ENM',
            SAL=&ESAL
        WHERE EMPNO=&EID;

        DBMS_OUTPUT.PUT_LINE('Employee Details Updated.');

    END IF;

    COMMIT;

END;
/
```

**Sample Input**

```
Employee ID : 9001
Employee Name : RAHUL
Employee Salary : 4200
```

**Output**

```
Employee Added Successfully.
```

---

# Program 2: Check Even or Odd

```sql
SET SERVEROUTPUT ON;

ACCEPT NUM1 NUMBER PROMPT 'Enter Any Number : '

DECLARE
    V_NUMBER NUMBER:=&NUM1;
BEGIN

    IF MOD(V_NUMBER,2)=0 THEN
        DBMS_OUTPUT.PUT_LINE(V_NUMBER||' is an EVEN Number');
    ELSE
        DBMS_OUTPUT.PUT_LINE(V_NUMBER||' is an ODD Number');
    END IF;

END;
/
```

**Sample Input**

```
25
```

**Output**

```
25 is an ODD Number
```

---

# Program 3: Salary Update Based on Department

```sql
SET SERVEROUTPUT ON;

ACCEPT EMPID NUMBER PROMPT 'Enter Employee ID : '

DECLARE

    V_DEPARTMENT EMP.DEPTNO%TYPE;
    V_BONUS EMP.COMM%TYPE;

BEGIN

    SELECT DEPTNO,NVL(COMM,0)
    INTO V_DEPARTMENT,V_BONUS
    FROM EMP
    WHERE EMPNO=&EMPID;

    IF V_DEPARTMENT=10 THEN

        UPDATE EMP
        SET SAL=SAL*1.10
        WHERE EMPNO=&EMPID;

        DBMS_OUTPUT.PUT_LINE('10% Salary Increment Applied.');

    ELSIF V_DEPARTMENT=20 THEN

        UPDATE EMP
        SET SAL=SAL*1.15
        WHERE EMPNO=&EMPID;

        DBMS_OUTPUT.PUT_LINE('15% Salary Increment Applied.');

    ELSE

        UPDATE EMP
        SET SAL=SAL+V_BONUS
        WHERE EMPNO=&EMPID;

        DBMS_OUTPUT.PUT_LINE('Commission Added to Salary.');

    END IF;

    COMMIT;

END;
/
```

**Sample Input**

```
Employee ID : 7788
```

**Output**

```
15% Salary Increment Applied.
```

---

# Program 4: Continue Statement

```sql
CREATE TABLE SAMPLE_VALUES
(
    VALUE_NO NUMBER
);

SET SERVEROUTPUT ON;

BEGIN

    FOR I IN 1..10 LOOP

        IF I=4 OR I=9 THEN
            CONTINUE;
        END IF;

        INSERT INTO SAMPLE_VALUES
        VALUES(I);

    END LOOP;

    COMMIT;

    DBMS_OUTPUT.PUT_LINE('Values Inserted Successfully.');

END;
/
```

**Output**

```
Values Inserted Successfully.
```

**Table Data**

```
1
2
3
5
6
7
8
10
```

---

# Program 5: Delete Employees by Job

```sql
SET SERVEROUTPUT ON;

ACCEPT JOBTITLE CHAR PROMPT 'Enter Job Name : '

VARIABLE TOTAL_ROWS NUMBER;

BEGIN

    DELETE FROM EMP
    WHERE JOB=UPPER('&JOBTITLE');

    :TOTAL_ROWS:=SQL%ROWCOUNT;

    DBMS_OUTPUT.PUT_LINE('Deleted Records : '||:TOTAL_ROWS);

    COMMIT;

END;
/

PRINT TOTAL_ROWS;
```

**Sample Input**

```
CLERK
```

**Output**

```
Deleted Records : 4

TOTAL_ROWS
----------
4
```

---

# Program 6: Display Top N Salaries

```sql
SET SERVEROUTPUT ON;

ACCEPT LIMIT_NO NUMBER PROMPT 'Enter Top N Employees : '

DECLARE

    CURSOR EMP_CURSOR IS
    SELECT EMPNO,ENAME,SAL
    FROM EMP
    ORDER BY SAL DESC;

    V_ID EMP.EMPNO%TYPE;
    V_NAME EMP.ENAME%TYPE;
    V_SALARY EMP.SAL%TYPE;

    V_COUNT NUMBER:=0;

BEGIN

    OPEN EMP_CURSOR;

    LOOP

        FETCH EMP_CURSOR INTO V_ID,V_NAME,V_SALARY;

        EXIT WHEN EMP_CURSOR%NOTFOUND;

        V_COUNT:=V_COUNT+1;

        EXIT WHEN V_COUNT>&LIMIT_NO;

        DBMS_OUTPUT.PUT_LINE(
        V_ID||'   '||
        RPAD(V_NAME,12)||'   '||
        V_SALARY);

    END LOOP;

    CLOSE EMP_CURSOR;

END;
/
```

**Sample Input**

```
3
```

**Output**

```
7839   KING         5000
7788   SCOTT        3000
7902   FORD         3000
```

---

# Program 7: Employees Earning Above Average Salary

```sql
SET SERVEROUTPUT ON;

DECLARE

    CURSOR AVG_CURSOR IS
    SELECT EMPNO,ENAME,SAL
    FROM EMP
    WHERE SAL>(
        SELECT AVG(SAL)
        FROM EMP
    );

    REC AVG_CURSOR%ROWTYPE;

BEGIN

    OPEN AVG_CURSOR;

    LOOP

        FETCH AVG_CURSOR INTO REC;

        EXIT WHEN AVG_CURSOR%NOTFOUND;

        DBMS_OUTPUT.PUT_LINE(
        REC.EMPNO||'   '||
        RPAD(REC.ENAME,10)||'   '||
        REC.SAL);

    END LOOP;

    CLOSE AVG_CURSOR;

END;
/
```

**Output**

```
7566   JONES      2975
7788   SCOTT      3000
7839   KING       5000
7902   FORD       3000
```

---

# Program 8: Employees with Salary Greater than 2000

```sql
SET SERVEROUTPUT ON;

DECLARE

    CURSOR EMP_LIST IS
    SELECT ENAME,SAL,HIREDATE
    FROM EMP
    WHERE SAL>2000
    AND HIREDATE>TO_DATE('01-JAN-1981','DD-MON-YYYY');

    EMP_NAME EMP.ENAME%TYPE;
    EMP_SAL EMP.SAL%TYPE;
    JOIN_DATE EMP.HIREDATE%TYPE;

BEGIN

    OPEN EMP_LIST;

    LOOP

        FETCH EMP_LIST INTO EMP_NAME,EMP_SAL,JOIN_DATE;

        EXIT WHEN EMP_LIST%NOTFOUND;

        DBMS_OUTPUT.PUT_LINE(
        EMP_NAME||' earns Rs.'||
        EMP_SAL||
        ' | Joined : '||
        TO_CHAR(JOIN_DATE,'DD-MON-YYYY'));

    END LOOP;

    CLOSE EMP_LIST;

END;
/
```

**Output**

```
JONES earns Rs.2975 | Joined : 02-APR-1981
SCOTT earns Rs.3000 | Joined : 19-APR-1987
KING earns Rs.5000 | Joined : 17-NOV-1981
```

---

# Program 9: Display Employee Joining Date and Day

```sql
SET SERVEROUTPUT ON;

DECLARE

    CURSOR DATE_CURSOR IS
    SELECT ENAME,
           TO_CHAR(HIREDATE,'DD-MM-YYYY') JOINDATE,
           TO_CHAR(HIREDATE,'DAY') WEEKDAY
    FROM EMP
    ORDER BY HIREDATE;

    EMP_NAME EMP.ENAME%TYPE;
    DATE_VALUE VARCHAR2(20);
    DAY_VALUE VARCHAR2(20);

BEGIN

    OPEN DATE_CURSOR;

    LOOP

        FETCH DATE_CURSOR
        INTO EMP_NAME,DATE_VALUE,DAY_VALUE;

        EXIT WHEN DATE_CURSOR%NOTFOUND;

        DBMS_OUTPUT.PUT_LINE(
        RPAD(EMP_NAME,12)||
        DATE_VALUE||'   '||
        DAY_VALUE);

    END LOOP;

    CLOSE DATE_CURSOR;

END;
/
```

**Output**

```
SMITH       17-12-1980   WEDNESDAY
ALLEN       20-02-1981   FRIDAY
WARD        22-02-1981   SUNDAY
```

---

# Program 10: Display Employee Commission

```sql
SET SERVEROUTPUT ON;

DECLARE

    CURSOR COMM_CURSOR IS
    SELECT ENAME,
           NVL(TO_CHAR(COMM),'NIL') BONUS
    FROM EMP;

    EMPLOYEE EMP.ENAME%TYPE;
    COMMISSION VARCHAR2(30);

BEGIN

    OPEN COMM_CURSOR;

    LOOP

        FETCH COMM_CURSOR
        INTO EMPLOYEE,COMMISSION;

        EXIT WHEN COMM_CURSOR%NOTFOUND;

        DBMS_OUTPUT.PUT_LINE(
        RPAD(EMPLOYEE,12)||
        COMMISSION);

    END LOOP;

    CLOSE COMM_CURSOR;

END;
/
```

**Output**

```
SMITH       NIL
ALLEN       300
WARD        500
JONES       NIL
MARTIN      1400
```
