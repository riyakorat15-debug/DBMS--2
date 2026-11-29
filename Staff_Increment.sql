
SET SERVEROUTPUT ON;

BEGIN
    UPDATE STAFF
    SET Basicpay = Basicpay * 1.10
    WHERE Dno = 10;

    IF SQL%ROWCOUNT > 0 THEN
        DBMS_OUTPUT.PUT_LINE(
            SQL%ROWCOUNT || ' Staff Members Salary Updated Successfully.'
        );
    ELSE
        DBMS_OUTPUT.PUT_LINE(
            'No Staff Members Found in Department 10.'
        );
    END IF;

    COMMIT;
END;
/
