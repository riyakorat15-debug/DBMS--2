
SET SERVEROUTPUT ON;

DECLARE
    CURSOR C_STAFF IS
        SELECT Sname, Basicpay
        FROM (
            SELECT Sname, Basicpay
            FROM STAFF
            ORDER BY Basicpay DESC
        )
        WHERE ROWNUM <= 3;

BEGIN
    DBMS_OUTPUT.PUT_LINE('Top 3 Highest Paid Staff Members');

    FOR REC IN C_STAFF LOOP
        DBMS_OUTPUT.PUT_LINE(
            'Name: ' || REC.Sname ||
            ' | Basic Pay: ' || REC.Basicpay
        );
    END LOOP;
END;
/
