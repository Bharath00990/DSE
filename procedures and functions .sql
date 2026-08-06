1.

SET SERVEROUTPUT ON;

CREATE OR REPLACE PROCEDURE EMP_DETAILS
(
    P_EMPNO IN EMP.EMPNO%TYPE
)
IS
    V_ENAME  EMP.ENAME%TYPE;
    V_SAL    EMP.SAL%TYPE;
    V_DEPTNO EMP.DEPTNO%TYPE;
BEGIN
    SELECT ENAME, SAL, DEPTNO
    INTO V_ENAME, V_SAL, V_DEPTNO
    FROM EMP
    WHERE EMPNO = P_EMPNO;

    DBMS_OUTPUT.PUT_LINE('Employee Number : ' || P_EMPNO);
    DBMS_OUTPUT.PUT_LINE('Employee Name   : ' || V_ENAME);
    DBMS_OUTPUT.PUT_LINE('Salary          : ' || V_SAL);
    DBMS_OUTPUT.PUT_LINE('Department No   : ' || V_DEPTNO);

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Employee Not Found');
END;
/


Execute
EXEC EMP_DETAILS(101);

Employee Number : 101
Employee Name   : BHARATH
Salary          : 50000
Department No   : 10

