
SET SERVEROUTPUT ON;

DECLARE
    CURSOR C_DEPT IS
        SELECT DISTINCT Dno, Dname
        FROM STAFF;

    CURSOR C_STAFF(P_DNO NUMBER) IS
        SELECT SID, Sname, Basicpay
        FROM STAFF
        WHERE Dno = P_DNO;

    V_HRA NUMBER;
    V_DA NUMBER;
    V_PF NUMBER;
    V_MEDICAL NUMBER := 500;
    V_GROSS NUMBER;
    V_TOTAL_GROSS NUMBER;
BEGIN
    FOR D IN C_DEPT LOOP

        V_TOTAL_GROSS := 0;

        DBMS_OUTPUT.PUT_LINE('Department: ' || D.Dname);
        DBMS_OUTPUT.PUT_LINE('----------------------');

        FOR S IN C_STAFF(D.Dno) LOOP

            V_HRA := S.Basicpay * 15 / 100;
            V_DA := S.Basicpay * 50 / 100;
            V_PF := S.Basicpay * 10 / 100;

            V_GROSS := S.Basicpay + V_HRA
                       + V_DA + V_MEDICAL - V_PF;

            V_TOTAL_GROSS := V_TOTAL_GROSS + V_GROSS;

            DBMS_OUTPUT.PUT_LINE(
                'Staff: ' || S.Sname ||
                ' | Basic Pay: ' || S.Basicpay
            );

        END LOOP;

        DBMS_OUTPUT.PUT_LINE(
            'Total Gross Pay: ' || V_TOTAL_GROSS
        );

        DBMS_OUTPUT.PUT_LINE(' ');

    END LOOP;
END;
/
